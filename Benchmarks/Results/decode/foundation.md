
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
|                foundation                |      3224 |      3330 |      3375 |      3424 |      3475 |      3668 |      3694 |       295 |
|                  jbird                   |      2120 |      2185 |      2224 |      2275 |      2327 |      3031 |      3681 |       443 |
|                    Δ                     |     -1104 |     -1145 |     -1151 |     -1149 |     -1148 |      -637 |       -13 |       148 |
|              Improvement %               |        34 |        34 |        34 |        34 |        33 |        17 |         0 |       148 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3226 |      3330 |      3377 |      3424 |      3478 |      3670 |      3698 |       295 |
|                  jbird                   |      2122 |      2187 |      2224 |      2273 |      2329 |      3033 |      3685 |       443 |
|                    Δ                     |     -1104 |     -1143 |     -1153 |     -1151 |     -1149 |      -637 |       -13 |       148 |
|              Improvement %               |        34 |        34 |        34 |        34 |        33 |        17 |         0 |       148 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       310 |       300 |       296 |       292 |       288 |       273 |       271 |       295 |
|                  jbird                   |       472 |       458 |       450 |       440 |       430 |       330 |       272 |       443 |
|                    Δ                     |       162 |       158 |       154 |       148 |       142 |        57 |         1 |       148 |
|              Improvement %               |        52 |        53 |        52 |        51 |        49 |        21 |         0 |       148 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       295 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       443 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       148 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       295 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       443 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       295 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       443 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       295 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       443 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       148 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       148 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       295 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       443 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       148 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       148 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       103 |       104 |       104 |       104 |       106 |       108 |       295 |
|                  jbird                   |        65 |        65 |        66 |        66 |        66 |        66 |        69 |       443 |
|                    Δ                     |       -38 |       -38 |       -38 |       -38 |       -38 |       -40 |       -39 |       148 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        38 |        36 |       148 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       295 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       443 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       148 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       148 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       798 |       831 |       850 |       874 |       906 |       986 |      1071 |      1161 |
|                  jbird                   |       548 |       566 |       574 |       585 |       598 |       625 |      5709 |      1712 |
|                    Δ                     |      -250 |      -265 |      -276 |      -289 |      -308 |      -361 |      4638 |       551 |
|              Improvement %               |        31 |        32 |        32 |        33 |        34 |        37 |      -433 |       551 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       800 |       833 |       852 |       874 |       906 |       988 |      1073 |      1161 |
|                  jbird                   |       550 |       568 |       576 |       587 |       598 |       624 |       776 |      1712 |
|                    Δ                     |      -250 |      -265 |      -276 |      -287 |      -308 |      -364 |      -297 |       551 |
|              Improvement %               |        31 |        32 |        32 |        33 |        34 |        37 |        28 |       551 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1252 |      1204 |      1176 |      1145 |      1104 |      1014 |       934 |      1161 |
|                  jbird                   |      1823 |      1768 |      1742 |      1711 |      1674 |      1601 |       175 |      1712 |
|                    Δ                     |       571 |       564 |       566 |       566 |       570 |       587 |      -759 |       551 |
|              Improvement %               |        46 |        47 |        48 |        49 |        52 |        58 |       -81 |       551 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1161 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      1712 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1161 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1712 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1161 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1712 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1161 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1712 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       551 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       551 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1161 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1712 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       551 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       551 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1161 |
|                  jbird                   |        16 |        16 |        16 |        16 |        17 |        17 |        17 |      1712 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |        -9 |       -10 |       -10 |       551 |
|              Improvement %               |        38 |        38 |        38 |        38 |        35 |        37 |        37 |       551 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1161 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1712 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       551 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       551 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1585 |      1671 |      1704 |      1740 |      1779 |      1880 |      2003 |       584 |
|                  jbird                   |      1052 |      1100 |      1129 |      1163 |      1182 |      1240 |      8111 |       874 |
|                    Δ                     |      -533 |      -571 |      -575 |      -577 |      -597 |      -640 |      6108 |       290 |
|              Improvement %               |        34 |        34 |        34 |        33 |        34 |        34 |      -305 |       290 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1586 |      1672 |      1706 |      1741 |      1779 |      1881 |      1996 |       584 |
|                  jbird                   |      1054 |      1102 |      1130 |      1163 |      1184 |      1242 |      1474 |       874 |
|                    Δ                     |      -532 |      -570 |      -576 |      -578 |      -595 |      -639 |      -522 |       290 |
|              Improvement %               |        34 |        34 |        34 |        33 |        33 |        34 |        26 |       290 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       631 |       599 |       587 |       575 |       562 |       532 |       499 |       584 |
|                  jbird                   |       950 |       909 |       885 |       860 |       846 |       807 |       123 |       874 |
|                    Δ                     |       319 |       310 |       298 |       285 |       284 |       275 |      -376 |       290 |
|              Improvement %               |        51 |        52 |        51 |        50 |        51 |        52 |       -75 |       290 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       584 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       874 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       290 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       290 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       584 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       874 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       290 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       290 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       584 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       874 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       290 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       290 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       584 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       874 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       290 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       290 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       584 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       874 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       290 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       290 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        51 |        51 |        52 |        52 |        52 |        53 |        54 |       584 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        34 |        35 |       874 |
|                    Δ                     |       -18 |       -18 |       -19 |       -19 |       -19 |       -19 |       -19 |       290 |
|              Improvement %               |        35 |        35 |        37 |        37 |        37 |        36 |        35 |       290 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       584 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       874 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       290 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       290 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        18 |        18 |        18 |        59 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        89 |
|                    Δ                     |        -5 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        30 |
|              Improvement %               |        31 |        35 |        35 |        35 |        33 |        33 |        33 |        30 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        18 |        18 |        18 |        59 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        89 |
|                    Δ                     |        -5 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        30 |
|              Improvement %               |        31 |        35 |        35 |        35 |        33 |        33 |        33 |        30 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        61 |        60 |        59 |        58 |        57 |        55 |        55 |        59 |
|                  jbird                   |        92 |        90 |        88 |        87 |        86 |        80 |        80 |        89 |
|                    Δ                     |        31 |        30 |        29 |        29 |        29 |        25 |        25 |        30 |
|              Improvement %               |        51 |        50 |        49 |        50 |        51 |        45 |        45 |        30 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        36 |        36 |        36 |        36 |        36 |        36 |        59 |
|                  jbird                   |        38 |        41 |        41 |        41 |        41 |        41 |        41 |        89 |
|                    Δ                     |         3 |         5 |         5 |         5 |         5 |         5 |         5 |        30 |
|              Improvement %               |        -9 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |        30 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        59 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        59 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        59 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        89 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        30 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        30 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        59 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        89 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        30 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        30 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       513 |       513 |       513 |       513 |       514 |       523 |       523 |        59 |
|                  jbird                   |       326 |       327 |       327 |       327 |       329 |       336 |       336 |        89 |
|                    Δ                     |      -187 |      -186 |      -186 |      -186 |      -185 |      -187 |      -187 |        30 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |        30 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        59 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        89 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        30 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        30 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       201 |       211 |       217 |       225 |       240 |       262 |       327 |      4465 |
|                  jbird                   |       137 |       143 |       149 |       156 |       160 |       179 |       242 |      6507 |
|                    Δ                     |       -64 |       -68 |       -68 |       -69 |       -80 |       -83 |       -85 |      2042 |
|              Improvement %               |        32 |        32 |        31 |        31 |        33 |        32 |        26 |      2042 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       203 |       213 |       219 |       227 |       240 |       263 |       328 |      4465 |
|                  jbird                   |       139 |       144 |       151 |       158 |       162 |       175 |       243 |      6507 |
|                    Δ                     |       -64 |       -69 |       -68 |       -69 |       -78 |       -88 |       -85 |      2042 |
|              Improvement %               |        32 |        32 |        31 |        30 |        32 |        33 |        26 |      2042 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4974 |      4731 |      4599 |      4443 |      4171 |      3823 |      3061 |      4465 |
|                  jbird                   |      7306 |      7015 |      6723 |      6419 |      6247 |      5599 |      4139 |      6507 |
|                    Δ                     |      2332 |      2284 |      2124 |      1976 |      2076 |      1776 |      1078 |      2042 |
|              Improvement %               |        47 |        48 |        46 |        44 |        50 |        46 |        35 |      2042 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      4465 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      6507 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2042 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2042 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4465 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6507 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2042 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2042 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4465 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6507 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2042 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2042 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4465 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6507 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2042 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2042 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4465 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6507 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2042 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2042 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6501 |      6504 |      6504 |      6504 |      6521 |      6726 |      6814 |      4465 |
|                  jbird                   |      4133 |      4135 |      4135 |      4135 |      4151 |      4317 |      4369 |      6507 |
|                    Δ                     |     -2368 |     -2369 |     -2369 |     -2369 |     -2370 |     -2409 |     -2445 |      2042 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      2042 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4465 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6507 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2042 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2042 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1073 |      1137 |      1166 |      1193 |      1221 |      1290 |      1372 |       853 |
|                  jbird                   |        80 |        89 |        92 |        95 |        97 |       112 |       163 |     10420 |
|                    Δ                     |      -993 |     -1048 |     -1074 |     -1098 |     -1124 |     -1178 |     -1209 |      9567 |
|              Improvement %               |        93 |        92 |        92 |        92 |        92 |        91 |        88 |      9567 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1139 |      1166 |      1194 |      1222 |      1288 |      1376 |       853 |
|                  jbird                   |        82 |        90 |        94 |        97 |        99 |       112 |       167 |     10420 |
|                    Δ                     |      -993 |     -1049 |     -1072 |     -1097 |     -1123 |     -1176 |     -1209 |      9567 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        91 |        88 |      9567 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       932 |       880 |       858 |       839 |       820 |       776 |       729 |       853 |
|                  jbird                   |     12442 |     11279 |     10823 |     10503 |     10279 |      8927 |      6127 |     10420 |
|                    Δ                     |     11510 |     10399 |      9965 |      9664 |      9459 |      8151 |      5398 |      9567 |
|              Improvement %               |      1235 |      1182 |      1161 |      1152 |      1154 |      1050 |       740 |      9567 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       853 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     10420 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      9567 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9567 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       853 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10420 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9567 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9567 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       853 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10420 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9567 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9567 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       853 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     10420 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9567 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9567 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       853 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |     10420 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      9567 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      9567 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     38919 |     38928 |     38928 |     38961 |     38961 |     39354 |     42151 |       853 |
|                  jbird                   |      2709 |      2710 |      2710 |      2710 |      2710 |      2726 |      3004 |     10420 |
|                    Δ                     |    -36210 |    -36218 |    -36218 |    -36251 |    -36251 |    -36628 |    -39147 |      9567 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      9567 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       853 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     10420 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9567 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9567 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27182 |     27574 |     27853 |     28066 |     28459 |     29171 |     29171 |        36 |
|                  jbird                   |      7861 |      8024 |      8135 |      8430 |      8569 |      8774 |      8920 |       122 |
|                    Δ                     |    -19321 |    -19550 |    -19718 |    -19636 |    -19890 |    -20397 |    -20251 |        86 |
|              Improvement %               |        71 |        71 |        71 |        70 |        70 |        70 |        69 |        86 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27175 |     27558 |     27836 |     28066 |     28475 |     29161 |     29161 |        36 |
|                  jbird                   |      7861 |      8020 |      8131 |      8430 |      8569 |      8782 |      8920 |       122 |
|                    Δ                     |    -19314 |    -19538 |    -19705 |    -19636 |    -19906 |    -20379 |    -20241 |        86 |
|              Improvement %               |        71 |        71 |        71 |        70 |        70 |        70 |        69 |        86 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        37 |        36 |        36 |        36 |        35 |        34 |        34 |        36 |
|                  jbird                   |       127 |       125 |       123 |       119 |       117 |       114 |       112 |       122 |
|                    Δ                     |        90 |        89 |        87 |        83 |        82 |        80 |        78 |        86 |
|              Improvement %               |       243 |       247 |       242 |       231 |       234 |       235 |       229 |        86 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        36 |
|                  jbird                   |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       122 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |        86 |
|              Improvement %               |        -3 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        86 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        36 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        36 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        36 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       122 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        86 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        86 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        36 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       122 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        86 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        86 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       857 |       858 |       858 |       858 |       858 |       858 |       858 |        36 |
|                  jbird                   |       268 |       268 |       268 |       268 |       268 |       273 |       273 |       122 |
|                    Δ                     |      -589 |      -590 |      -590 |      -590 |      -590 |      -585 |      -585 |        86 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        68 |        68 |        86 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        36 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       122 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        86 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        86 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       701 |       739 |       754 |       769 |       795 |       961 |      1030 |      1304 |
|                  jbird                   |        64 |        66 |        67 |        69 |        70 |        82 |       174 |     14062 |
|                    Δ                     |      -637 |      -673 |      -687 |      -700 |      -725 |      -879 |      -856 |     12758 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        83 |     12758 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       703 |       741 |       756 |       771 |       794 |       963 |      1022 |      1304 |
|                  jbird                   |        66 |        67 |        69 |        70 |        72 |        83 |       176 |     14062 |
|                    Δ                     |      -637 |      -674 |      -687 |      -701 |      -722 |      -880 |      -846 |     12758 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        83 |     12758 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1427 |      1353 |      1327 |      1301 |      1258 |      1041 |       971 |      1304 |
|                  jbird                   |     15595 |     15215 |     14855 |     14591 |     14303 |     12215 |      5733 |     14062 |
|                    Δ                     |     14168 |     13862 |     13528 |     13290 |     13045 |     11174 |      4762 |     12758 |
|              Improvement %               |       993 |      1025 |      1019 |      1022 |      1037 |      1073 |       490 |     12758 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1304 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     14062 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     12758 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     12758 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1304 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14062 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12758 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12758 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1304 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14062 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12758 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12758 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1304 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14062 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     12758 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     12758 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1304 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     14062 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |     12758 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     12758 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     23382 |     23396 |     23396 |     23396 |     23413 |     23773 |     25634 |      1304 |
|                  jbird                   |      1994 |      1995 |      1995 |      1995 |      1995 |      2010 |      2184 |     14062 |
|                    Δ                     |    -21388 |    -21401 |    -21401 |    -21401 |    -21418 |    -21763 |    -23450 |     12758 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        91 |     12758 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1304 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14062 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     12758 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     12758 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       400 |       414 |       422 |       431 |       449 |       503 |       578 |      2323 |
|                  jbird                   |        43 |        45 |        46 |        47 |        49 |        59 |       134 |     19969 |
|                    Δ                     |      -357 |      -369 |      -376 |      -384 |      -400 |      -444 |      -444 |     17646 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        77 |     17646 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       402 |       416 |       424 |       434 |       449 |       502 |       580 |      2323 |
|                  jbird                   |        45 |        47 |        48 |        49 |        51 |        61 |       136 |     19969 |
|                    Δ                     |      -357 |      -369 |      -376 |      -385 |      -398 |      -441 |      -444 |     17646 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        77 |     17646 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2500 |      2415 |      2371 |      2319 |      2229 |      1987 |      1731 |      2323 |
|                  jbird                   |     23032 |     22255 |     21615 |     21295 |     20239 |     16927 |      7453 |     19969 |
|                    Δ                     |     20532 |     19840 |     19244 |     18976 |     18010 |     14940 |      5722 |     17646 |
|              Improvement %               |       821 |       822 |       812 |       818 |       808 |       752 |       331 |     17646 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      2323 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     19969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17646 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17646 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2323 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17646 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17646 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2323 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17646 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17646 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2323 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     19969 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     17646 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     17646 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2323 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     19969 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     17646 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     17646 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11951 |     11952 |     11952 |     11952 |     11969 |     12141 |     13067 |      2323 |
|                  jbird                   |      1303 |      1304 |      1304 |      1304 |      1304 |      1310 |      1375 |     19969 |
|                    Δ                     |    -10648 |    -10648 |    -10648 |    -10648 |    -10665 |    -10831 |    -11692 |     17646 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     17646 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2323 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     19969 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     17646 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     17646 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     31708 |     34015 |     34399 |     34751 |     36351 |     50335 |     87167 |     26182 |
|                  jbird                   |      7916 |      8167 |      8255 |      8423 |      8751 |     10087 |     50833 |     85531 |
|                    Δ                     |    -23792 |    -25848 |    -26144 |    -26328 |    -27600 |    -40248 |    -36334 |     59349 |
|              Improvement %               |        75 |        76 |        76 |        76 |        76 |        80 |        42 |     59349 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        36 |        36 |        36 |        38 |        52 |        89 |     26182 |
|                  jbird                   |        10 |        10 |        10 |        10 |        11 |        13 |        52 |     85531 |
|                    Δ                     |       -23 |       -26 |       -26 |       -26 |       -27 |       -39 |       -37 |     59349 |
|              Improvement %               |        70 |        72 |        72 |        72 |        71 |        75 |        42 |     59349 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        29 |        29 |        29 |        28 |        20 |        11 |     26182 |
|                  jbird                   |       126 |       122 |       121 |       119 |       114 |        99 |        20 |     85531 |
|                    Δ                     |        94 |        93 |        92 |        90 |        86 |        79 |         9 |     59349 |
|              Improvement %               |       294 |       321 |       317 |       310 |       307 |       395 |        82 |     59349 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     26182 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     85531 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59349 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59349 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26182 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85531 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59349 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59349 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26182 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85531 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59349 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59349 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     26182 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     85531 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     59349 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     59349 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     26182 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     85531 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     59349 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     59349 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1002 |      1002 |      1004 |      1005 |      1005 |      1021 |      1068 |     26182 |
|                  jbird                   |       214 |       214 |       214 |       214 |       215 |       219 |       248 |     85531 |
|                    Δ                     |      -788 |      -788 |      -790 |      -791 |      -790 |      -802 |      -820 |     59349 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        77 |     59349 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     26182 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     85531 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     59349 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     59349 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2688 |      2765 |      2802 |      2841 |      2873 |      3027 |      3218 |       356 |
|                  jbird                   |      1629 |      1684 |      1718 |      1747 |      1774 |      1875 |      2060 |       580 |
|                    Δ                     |     -1059 |     -1081 |     -1084 |     -1094 |     -1099 |     -1152 |     -1158 |       224 |
|              Improvement %               |        39 |        39 |        39 |        39 |        38 |        38 |        36 |       224 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2690 |      2767 |      2802 |      2841 |      2871 |      3031 |      3221 |       356 |
|                  jbird                   |      1631 |      1687 |      1718 |      1747 |      1773 |      1880 |      2063 |       580 |
|                    Δ                     |     -1059 |     -1080 |     -1084 |     -1094 |     -1098 |     -1151 |     -1158 |       224 |
|              Improvement %               |        39 |        39 |        39 |        39 |        38 |        38 |        36 |       224 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       372 |       362 |       357 |       352 |       348 |       330 |       311 |       356 |
|                  jbird                   |       614 |       594 |       582 |       573 |       564 |       534 |       486 |       580 |
|                    Δ                     |       242 |       232 |       225 |       221 |       216 |       204 |       175 |       224 |
|              Improvement %               |        65 |        64 |        63 |        63 |        62 |        62 |        56 |       224 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       356 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       580 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       224 |
|              Improvement %               |        -9 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       224 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       356 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       580 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       224 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       224 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       356 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       580 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       224 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       224 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       356 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       580 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       224 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       224 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       356 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       580 |
|                    Δ                     |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |       224 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       224 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       356 |
|                  jbird                   |        44 |        44 |        44 |        44 |        44 |        45 |        46 |       580 |
|                    Δ                     |       -31 |       -31 |       -31 |       -31 |       -31 |       -32 |       -32 |       224 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        42 |        41 |       224 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       356 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       580 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       224 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       224 |

<p>
</details>

