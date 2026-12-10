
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
|                foundation                |      3297 |      3463 |      3516 |      3570 |      3607 |      4366 |      5019 |       283 |
|                  jbird                   |      2157 |      2281 |      2308 |      2335 |      2372 |      3107 |      9073 |       424 |
|                    Δ                     |     -1140 |     -1182 |     -1208 |     -1235 |     -1235 |     -1259 |      4054 |       141 |
|              Improvement %               |        35 |        34 |        34 |        35 |        34 |        29 |       -81 |       141 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3299 |      3463 |      3518 |      3568 |      3607 |      4375 |      5024 |       283 |
|                  jbird                   |      2159 |      2284 |      2310 |      2339 |      2372 |      2974 |      3543 |       424 |
|                    Δ                     |     -1140 |     -1179 |     -1208 |     -1229 |     -1235 |     -1401 |     -1481 |       141 |
|              Improvement %               |        35 |        34 |        34 |        34 |        34 |        32 |        29 |       141 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       303 |       289 |       284 |       280 |       277 |       229 |       199 |       283 |
|                  jbird                   |       464 |       439 |       433 |       428 |       422 |       322 |       110 |       424 |
|                    Δ                     |       161 |       150 |       149 |       148 |       145 |        93 |       -89 |       141 |
|              Improvement %               |        53 |        52 |        52 |        53 |        52 |        41 |       -45 |       141 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       283 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       424 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       141 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       141 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       283 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       424 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       141 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       141 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       283 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       424 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       141 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       141 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       283 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       424 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       141 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       141 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       283 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       424 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       141 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       141 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       104 |       104 |       104 |       104 |       104 |       107 |       108 |       283 |
|                  jbird                   |        65 |        65 |        65 |        66 |        66 |        66 |        69 |       424 |
|                    Δ                     |       -39 |       -39 |       -39 |       -38 |       -38 |       -41 |       -39 |       141 |
|              Improvement %               |        38 |        38 |        38 |        37 |        37 |        38 |        36 |       141 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       283 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       424 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       141 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       141 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       822 |       888 |       910 |       943 |       991 |      1105 |      1203 |      1080 |
|                  jbird                   |       542 |       585 |       599 |       616 |       637 |       659 |       688 |      1643 |
|                    Δ                     |      -280 |      -303 |      -311 |      -327 |      -354 |      -446 |      -515 |       563 |
|              Improvement %               |        34 |        34 |        34 |        35 |        36 |        40 |        43 |       563 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       824 |       890 |       912 |       942 |       991 |      1107 |      1207 |      1080 |
|                  jbird                   |       544 |       587 |       601 |       617 |       638 |       660 |       690 |      1643 |
|                    Δ                     |      -280 |      -303 |      -311 |      -325 |      -353 |      -447 |      -517 |       563 |
|              Improvement %               |        34 |        34 |        34 |        35 |        36 |        40 |        43 |       563 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1217 |      1126 |      1099 |      1061 |      1010 |       905 |       831 |      1080 |
|                  jbird                   |      1846 |      1710 |      1670 |      1624 |      1571 |      1519 |      1454 |      1643 |
|                    Δ                     |       629 |       584 |       571 |       563 |       561 |       614 |       623 |       563 |
|              Improvement %               |        52 |        52 |        52 |        53 |        56 |        68 |        75 |       563 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1080 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      1643 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1080 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1080 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1080 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1643 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       563 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       563 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1080 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1643 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       563 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       563 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1080 |
|                  jbird                   |        16 |        16 |        16 |        16 |        17 |        17 |        17 |      1643 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |        -9 |       -10 |       -10 |       563 |
|              Improvement %               |        38 |        38 |        38 |        38 |        35 |        37 |        37 |       563 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1080 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1643 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       563 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       563 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1636 |      1752 |      1794 |      1894 |      1957 |      2109 |      2259 |       548 |
|                  jbird                   |      1078 |      1161 |      1183 |      1212 |      1249 |      1295 |      5511 |       835 |
|                    Δ                     |      -558 |      -591 |      -611 |      -682 |      -708 |      -814 |      3252 |       287 |
|              Improvement %               |        34 |        34 |        34 |        36 |        36 |        39 |      -144 |       287 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1637 |      1754 |      1796 |      1894 |      1956 |      2105 |      2261 |       548 |
|                  jbird                   |      1080 |      1163 |      1184 |      1214 |      1250 |      1298 |      1406 |       835 |
|                    Δ                     |      -557 |      -591 |      -612 |      -680 |      -706 |      -807 |      -855 |       287 |
|              Improvement %               |        34 |        34 |        34 |        36 |        36 |        38 |        38 |       287 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       611 |       571 |       557 |       528 |       511 |       474 |       443 |       548 |
|                  jbird                   |       927 |       861 |       846 |       825 |       801 |       772 |       181 |       835 |
|                    Δ                     |       316 |       290 |       289 |       297 |       290 |       298 |      -262 |       287 |
|              Improvement %               |        52 |        51 |        52 |        56 |        57 |        63 |       -59 |       287 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       548 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       835 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       287 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       287 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       548 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       835 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       287 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       287 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       548 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       835 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       287 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       287 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       548 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       835 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       287 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       287 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       548 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       835 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       287 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       287 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        52 |        52 |        52 |        53 |        54 |       548 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        34 |        35 |       835 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       287 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        36 |        35 |       287 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       548 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       835 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       287 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       287 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        19 |        19 |        19 |        56 |
|                  jbird                   |        11 |        12 |        12 |        12 |        12 |        13 |        13 |        86 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -7 |        -6 |        -6 |        30 |
|              Improvement %               |        35 |        33 |        33 |        33 |        37 |        32 |        32 |        30 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        19 |        19 |        19 |        56 |
|                  jbird                   |        11 |        12 |        12 |        12 |        12 |        13 |        13 |        86 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -7 |        -6 |        -6 |        30 |
|              Improvement %               |        35 |        33 |        33 |        33 |        37 |        32 |        32 |        30 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        57 |        56 |        55 |        53 |        52 |        52 |        56 |
|                  jbird                   |        88 |        87 |        86 |        85 |        82 |        78 |        78 |        86 |
|                    Δ                     |        30 |        30 |        30 |        30 |        29 |        26 |        26 |        30 |
|              Improvement %               |        52 |        53 |        54 |        55 |        55 |        50 |        50 |        30 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        36 |        36 |        36 |        36 |        36 |        36 |        56 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |        86 |
|                    Δ                     |         4 |         5 |         5 |         5 |         5 |         5 |         5 |        30 |
|              Improvement %               |       -11 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |        30 |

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
|                foundation                |       516 |       516 |       516 |       516 |       516 |       520 |       520 |        56 |
|                  jbird                   |       326 |       327 |       327 |       328 |       330 |       331 |       331 |        86 |
|                    Δ                     |      -190 |      -189 |      -189 |      -188 |      -186 |      -189 |      -189 |        30 |
|              Improvement %               |        37 |        37 |        37 |        36 |        36 |        36 |        36 |        30 |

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
|                foundation                |       205 |       222 |       227 |       235 |       249 |       266 |       409 |      4287 |
|                  jbird                   |       137 |       148 |       151 |       156 |       163 |       179 |       234 |      6388 |
|                    Δ                     |       -68 |       -74 |       -76 |       -79 |       -86 |       -87 |      -175 |      2101 |
|              Improvement %               |        33 |        33 |        33 |        34 |        35 |        33 |        43 |      2101 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       223 |       229 |       237 |       250 |       267 |       410 |      4287 |
|                  jbird                   |       139 |       150 |       153 |       158 |       165 |       179 |       235 |      6388 |
|                    Δ                     |       -67 |       -73 |       -76 |       -79 |       -85 |       -88 |      -175 |      2101 |
|              Improvement %               |        33 |        33 |        33 |        33 |        34 |        33 |        43 |      2101 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4883 |      4515 |      4399 |      4267 |      4021 |      3753 |      2447 |      4287 |
|                  jbird                   |      7284 |      6771 |      6615 |      6399 |      6155 |      5575 |      4279 |      6388 |
|                    Δ                     |      2401 |      2256 |      2216 |      2132 |      2134 |      1822 |      1832 |      2101 |
|              Improvement %               |        49 |        50 |        50 |        50 |        53 |        49 |        75 |      2101 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      4287 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      6388 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2101 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2101 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4287 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6388 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2101 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2101 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4287 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6388 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2101 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2101 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4287 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6388 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2101 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2101 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4287 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6388 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2101 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2101 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6504 |      6504 |      6504 |      6509 |      6525 |      6775 |      6830 |      4287 |
|                  jbird                   |      4124 |      4125 |      4127 |      4129 |      4143 |      4317 |      4350 |      6388 |
|                    Δ                     |     -2380 |     -2379 |     -2377 |     -2380 |     -2382 |     -2458 |     -2480 |      2101 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        36 |        36 |      2101 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4287 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6388 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2101 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2101 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1122 |      1217 |      1247 |      1309 |      1426 |      1576 |      1627 |       780 |
|                  jbird                   |        82 |        91 |        95 |       100 |       107 |       121 |       242 |      9996 |
|                    Δ                     |     -1040 |     -1126 |     -1152 |     -1209 |     -1319 |     -1455 |     -1385 |      9216 |
|              Improvement %               |        93 |        93 |        92 |        92 |        92 |        92 |        85 |      9216 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1123 |      1218 |      1248 |      1310 |      1428 |      1577 |      1635 |       780 |
|                  jbird                   |        84 |        93 |        97 |       102 |       109 |       122 |       238 |      9996 |
|                    Δ                     |     -1039 |     -1125 |     -1151 |     -1208 |     -1319 |     -1455 |     -1397 |      9216 |
|              Improvement %               |        93 |        92 |        92 |        92 |        92 |        92 |        85 |      9216 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       891 |       822 |       802 |       764 |       701 |       635 |       614 |       780 |
|                  jbird                   |     12134 |     10975 |     10567 |     10047 |      9327 |      8263 |      4130 |      9996 |
|                    Δ                     |     11243 |     10153 |      9765 |      9283 |      8626 |      7628 |      3516 |      9216 |
|              Improvement %               |      1262 |      1235 |      1218 |      1215 |      1231 |      1201 |       573 |      9216 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       780 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      9996 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      9216 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9216 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       780 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9996 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9216 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9216 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       780 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9996 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9216 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9216 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       780 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9996 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9216 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9216 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       780 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      9996 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      9216 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      9216 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     38919 |     38928 |     38928 |     38961 |     38961 |     39617 |     42158 |       780 |
|                  jbird                   |      2709 |      2710 |      2710 |      2710 |      2716 |      2728 |      3008 |      9996 |
|                    Δ                     |    -36210 |    -36218 |    -36218 |    -36251 |    -36245 |    -36889 |    -39150 |      9216 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      9216 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       780 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9996 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9216 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9216 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     28172 |     28492 |     28852 |     29819 |     30360 |     31325 |     31325 |        35 |
|                  jbird                   |      7947 |      8086 |      8200 |      8360 |      8479 |      8782 |      8802 |       122 |
|                    Δ                     |    -20225 |    -20406 |    -20652 |    -21459 |    -21881 |    -22543 |    -22523 |        87 |
|              Improvement %               |        72 |        72 |        72 |        72 |        72 |        72 |        72 |        87 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     28167 |     28459 |     28836 |     29819 |     30360 |     31315 |     31315 |        35 |
|                  jbird                   |      7949 |      8081 |      8196 |      8360 |      8479 |      8782 |      8811 |       122 |
|                    Δ                     |    -20218 |    -20378 |    -20640 |    -21459 |    -21881 |    -22533 |    -22504 |        87 |
|              Improvement %               |        72 |        72 |        72 |        72 |        72 |        72 |        72 |        87 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        34 |        33 |        32 |        32 |        35 |
|                  jbird                   |       126 |       124 |       122 |       120 |       118 |       114 |       114 |       122 |
|                    Δ                     |        91 |        89 |        87 |        86 |        85 |        82 |        82 |        87 |
|              Improvement %               |       260 |       254 |       249 |       253 |       258 |       256 |       256 |        87 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        35 |
|                  jbird                   |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       122 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |        87 |
|              Improvement %               |        -3 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        87 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        35 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       122 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        87 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        87 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        35 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       122 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        87 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        87 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       860 |       860 |       860 |       860 |       860 |       860 |        35 |
|                  jbird                   |       268 |       268 |       268 |       268 |       268 |       272 |       273 |       122 |
|                    Δ                     |      -591 |      -592 |      -592 |      -592 |      -592 |      -588 |      -587 |        87 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        68 |        68 |        87 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        35 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       122 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        87 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        87 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       722 |       776 |       792 |       817 |       850 |      1003 |      1069 |      1238 |
|                  jbird                   |        60 |        66 |        68 |        71 |        73 |        85 |       114 |     13834 |
|                    Δ                     |      -662 |      -710 |      -724 |      -746 |      -777 |      -918 |      -955 |     12596 |
|              Improvement %               |        92 |        91 |        91 |        91 |        91 |        92 |        89 |     12596 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       724 |       777 |       793 |       818 |       849 |      1005 |      1062 |      1238 |
|                  jbird                   |        62 |        68 |        70 |        72 |        75 |        85 |       118 |     13834 |
|                    Δ                     |      -662 |      -709 |      -723 |      -746 |      -774 |      -920 |      -944 |     12596 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        89 |     12596 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1385 |      1289 |      1263 |      1225 |      1176 |       997 |       936 |      1238 |
|                  jbird                   |     16655 |     15111 |     14623 |     14159 |     13735 |     11823 |      8782 |     13834 |
|                    Δ                     |     15270 |     13822 |     13360 |     12934 |     12559 |     10826 |      7846 |     12596 |
|              Improvement %               |      1103 |      1072 |      1058 |      1056 |      1068 |      1086 |       838 |     12596 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1238 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     13834 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12596 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1238 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13834 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12596 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1238 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13834 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12596 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1238 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13834 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     12596 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     12596 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1238 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     13834 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |     12596 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     12596 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     23382 |     23396 |     23396 |     23396 |     23413 |     23773 |     25632 |      1238 |
|                  jbird                   |      1994 |      1995 |      1995 |      1995 |      1995 |      2010 |      2183 |     13834 |
|                    Δ                     |    -21388 |    -21401 |    -21401 |    -21401 |    -21418 |    -21763 |    -23449 |     12596 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        91 |     12596 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1238 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13834 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     12596 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     12596 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       406 |       435 |       447 |       457 |       475 |       543 |       580 |      2209 |
|                  jbird                   |        43 |        47 |        48 |        50 |        52 |        61 |       106 |     19142 |
|                    Δ                     |      -363 |      -388 |      -399 |      -407 |      -423 |      -482 |      -474 |     16933 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        82 |     16933 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       437 |       449 |       459 |       475 |       544 |       583 |      2209 |
|                  jbird                   |        45 |        48 |        50 |        52 |        53 |        63 |       100 |     19142 |
|                    Δ                     |      -363 |      -389 |      -399 |      -407 |      -422 |      -481 |      -483 |     16933 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        83 |     16933 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2464 |      2301 |      2235 |      2189 |      2109 |      1844 |      1725 |      2209 |
|                  jbird                   |     23188 |     21471 |     20655 |     20063 |     19423 |     16287 |      9408 |     19142 |
|                    Δ                     |     20724 |     19170 |     18420 |     17874 |     17314 |     14443 |      7683 |     16933 |
|              Improvement %               |       841 |       833 |       824 |       817 |       821 |       783 |       445 |     16933 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      2209 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     19142 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16933 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16933 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19142 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16933 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16933 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19142 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16933 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16933 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2209 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     19142 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16933 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16933 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2209 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     19142 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     16933 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     16933 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11951 |     11952 |     11952 |     11952 |     11969 |     12141 |     13260 |      2209 |
|                  jbird                   |      1303 |      1304 |      1304 |      1304 |      1304 |      1313 |      1375 |     19142 |
|                    Δ                     |    -10648 |    -10648 |    -10648 |    -10648 |    -10665 |    -10828 |    -11885 |     16933 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        90 |     16933 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2209 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     19142 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16933 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16933 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     32000 |     34527 |     35935 |     37471 |     40351 |     49183 |     90833 |     24938 |
|                  jbird                   |      7833 |      8503 |      8711 |      8959 |      9255 |     10879 |     43083 |     81730 |
|                    Δ                     |    -24167 |    -26024 |    -27224 |    -28512 |    -31096 |    -38304 |    -47750 |     56792 |
|              Improvement %               |        76 |        75 |        76 |        76 |        77 |        78 |        53 |     56792 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        36 |        38 |        39 |        42 |        51 |        93 |     24938 |
|                  jbird                   |         9 |        10 |        10 |        11 |        11 |        13 |        45 |     81730 |
|                    Δ                     |       -25 |       -26 |       -28 |       -28 |       -31 |       -38 |       -48 |     56792 |
|              Improvement %               |        74 |        72 |        74 |        72 |        74 |        75 |        52 |     56792 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        29 |        28 |        27 |        25 |        20 |        11 |     24938 |
|                  jbird                   |       128 |       118 |       115 |       112 |       108 |        92 |        23 |     81730 |
|                    Δ                     |        97 |        89 |        87 |        85 |        83 |        72 |        12 |     56792 |
|              Improvement %               |       313 |       307 |       311 |       315 |       332 |       360 |       109 |     56792 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     24938 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     81730 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56792 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56792 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24938 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81730 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56792 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56792 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24938 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81730 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56792 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56792 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     24938 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     81730 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     56792 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     56792 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     24938 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     81730 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     56792 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     56792 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1002 |      1002 |      1004 |      1005 |      1005 |      1022 |      1068 |     24938 |
|                  jbird                   |       214 |       214 |       214 |       214 |       215 |       219 |       249 |     81730 |
|                    Δ                     |      -788 |      -788 |      -790 |      -791 |      -790 |      -803 |      -819 |     56792 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        77 |     56792 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     24938 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     81730 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     56792 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     56792 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2752 |      2884 |      2941 |      2988 |      3021 |      3152 |      3279 |       340 |
|                  jbird                   |      1646 |      1751 |      1781 |      1804 |      1832 |      1942 |      2044 |       561 |
|                    Δ                     |     -1106 |     -1133 |     -1160 |     -1184 |     -1189 |     -1210 |     -1235 |       221 |
|              Improvement %               |        40 |        39 |        39 |        40 |        39 |        38 |        38 |       221 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2755 |      2886 |      2941 |      2988 |      3025 |      3146 |      3280 |       340 |
|                  jbird                   |      1648 |      1750 |      1782 |      1805 |      1832 |      1950 |      2043 |       561 |
|                    Δ                     |     -1107 |     -1136 |     -1159 |     -1183 |     -1193 |     -1196 |     -1237 |       221 |
|              Improvement %               |        40 |        39 |        39 |        40 |        39 |        38 |        38 |       221 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       363 |       347 |       340 |       335 |       331 |       317 |       305 |       340 |
|                  jbird                   |       608 |       571 |       562 |       555 |       546 |       515 |       489 |       561 |
|                    Δ                     |       245 |       224 |       222 |       220 |       215 |       198 |       184 |       221 |
|              Improvement %               |        67 |        65 |        65 |        66 |        65 |        62 |        60 |       221 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       340 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       561 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       221 |
|              Improvement %               |        -9 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       221 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       340 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       221 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       221 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       340 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       221 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       221 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       340 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       561 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       221 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       221 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       340 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       561 |
|                    Δ                     |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |       221 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       221 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       340 |
|                  jbird                   |        44 |        44 |        44 |        44 |        44 |        45 |        46 |       561 |
|                    Δ                     |       -31 |       -31 |       -31 |       -31 |       -31 |       -32 |       -32 |       221 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        42 |        41 |       221 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       340 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       561 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       221 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       221 |

<p>
</details>

