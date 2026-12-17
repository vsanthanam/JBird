
## Comparing results between 'foundation' and 'jbird'

```
Host 'vsanthanam-HK4PYT74LG' with 16 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 25.6.0: Mon Oct 12 00:39:48 PDT 2026; root:xnu-12377.161.15.701.48~2/RELEASE_ARM64_T6041
```
## EncodeBenchmarks

### Encode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4425 |      4612 |      4641 |      4686 |      4792 |      5149 |      6274 |       214 |
|                  jbird                   |      2399 |      2585 |      2607 |      2632 |      2683 |      3310 |     13233 |       376 |
|                    Δ                     |     -2026 |     -2027 |     -2034 |     -2054 |     -2109 |     -1839 |      6959 |       162 |
|              Improvement %               |        46 |        44 |        44 |        44 |        44 |        36 |      -111 |       162 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4430 |      4616 |      4645 |      4694 |      4801 |      5161 |      6280 |       214 |
|                  jbird                   |      2404 |      2589 |      2613 |      2638 |      2685 |      3219 |      3571 |       376 |
|                    Δ                     |     -2026 |     -2027 |     -2032 |     -2056 |     -2116 |     -1942 |     -2709 |       162 |
|              Improvement %               |        46 |        44 |        44 |        44 |        44 |        38 |        43 |       162 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       226 |       217 |       216 |       213 |       209 |       194 |       159 |       214 |
|                  jbird                   |       417 |       387 |       383 |       380 |       373 |       302 |        76 |       376 |
|                    Δ                     |       191 |       170 |       167 |       167 |       164 |       108 |       -83 |       162 |
|              Improvement %               |        85 |        78 |        77 |        78 |        78 |        56 |       -52 |       162 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        21 |        21 |        25 |        25 |        25 |        25 |       214 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        21 |        21 |       376 |
|                    Δ                     |         1 |         0 |         0 |        -4 |        -4 |        -4 |        -4 |       162 |
|              Improvement %               |        -5 |         0 |         0 |        16 |        16 |        16 |        16 |       162 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       376 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       376 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       214 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       376 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       162 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       162 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7113 |      7113 |      7113 |      7113 |      7113 |      7113 |      7113 |       214 |
|                  jbird                   |      6197 |      6197 |      6197 |      6197 |      6197 |      6197 |      6197 |       376 |
|                    Δ                     |      -916 |      -916 |      -916 |      -916 |      -916 |      -916 |      -916 |       162 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       162 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        91 |        91 |        91 |        91 |        91 |        92 |        93 |       214 |
|                  jbird                   |        58 |        58 |        58 |        58 |        58 |        59 |        59 |       376 |
|                    Δ                     |       -33 |       -33 |       -33 |       -33 |       -33 |       -33 |       -34 |       162 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        37 |       162 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       214 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       376 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       162 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       162 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1105 |      1182 |      1191 |      1205 |      1220 |      1282 |      1339 |       832 |
|                  jbird                   |       603 |       658 |       665 |       674 |       686 |       736 |      8887 |      1469 |
|                    Δ                     |      -502 |      -524 |      -526 |      -531 |      -534 |      -546 |      7548 |       637 |
|              Improvement %               |        45 |        44 |        44 |        44 |        44 |        43 |      -564 |       637 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1109 |      1186 |      1196 |      1209 |      1225 |      1285 |      1350 |       832 |
|                  jbird                   |       607 |       663 |       669 |       678 |       690 |       740 |       778 |      1469 |
|                    Δ                     |      -502 |      -523 |      -527 |      -531 |      -535 |      -545 |      -572 |       637 |
|              Improvement %               |        45 |        44 |        44 |        44 |        44 |        42 |        42 |       637 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       905 |       847 |       840 |       830 |       821 |       781 |       747 |       832 |
|                  jbird                   |      1658 |      1519 |      1505 |      1485 |      1458 |      1360 |       113 |      1469 |
|                    Δ                     |       753 |       672 |       665 |       655 |       637 |       579 |      -634 |       637 |
|              Improvement %               |        83 |        79 |        79 |        79 |        78 |        74 |       -85 |       637 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        16 |        16 |        16 |        16 |        16 |        16 |       832 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1469 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       637 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       637 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       832 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1469 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       637 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       637 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       832 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1469 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       637 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       637 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3985 |      3987 |      3988 |      3988 |      3988 |      3988 |      3988 |       832 |
|                  jbird                   |      3203 |      3203 |      3204 |      3204 |      3204 |      3204 |      3204 |      1469 |
|                    Δ                     |      -782 |      -784 |      -784 |      -784 |      -784 |      -784 |      -784 |       637 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       637 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1515 |      1516 |      1778 |      1778 |      1778 |      1778 |      1778 |       832 |
|                  jbird                   |      1533 |      1533 |      1549 |      1549 |      1549 |      1549 |      1549 |      1469 |
|                    Δ                     |        18 |        17 |      -229 |      -229 |      -229 |      -229 |      -229 |       637 |
|              Improvement %               |        -1 |        -1 |        13 |        13 |        13 |        13 |        13 |       637 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        24 |       832 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        15 |        15 |      1469 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -8 |        -9 |       637 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        35 |        38 |       637 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3985 |      3987 |      3988 |      3988 |      3988 |      3988 |      3988 |       832 |
|                  jbird                   |      3203 |      3203 |      3204 |      3204 |      3204 |      3204 |      3204 |      1469 |
|                    Δ                     |      -782 |      -784 |      -784 |      -784 |      -784 |      -784 |      -784 |       637 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       637 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2200 |      2337 |      2349 |      2367 |      2392 |      2535 |      2584 |       424 |
|                  jbird                   |      1183 |      1304 |      1315 |      1330 |      1351 |      1414 |     10561 |       748 |
|                    Δ                     |     -1017 |     -1033 |     -1034 |     -1037 |     -1041 |     -1121 |      7977 |       324 |
|              Improvement %               |        46 |        44 |        44 |        44 |        44 |        44 |      -309 |       324 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2204 |      2341 |      2355 |      2372 |      2398 |      2527 |      2587 |       424 |
|                  jbird                   |      1193 |      1308 |      1319 |      1335 |      1357 |      1419 |      1479 |       748 |
|                    Δ                     |     -1011 |     -1033 |     -1036 |     -1037 |     -1041 |     -1108 |     -1108 |       324 |
|              Improvement %               |        46 |        44 |        44 |        44 |        43 |        44 |        43 |       324 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       454 |       428 |       426 |       423 |       418 |       395 |       387 |       424 |
|                  jbird                   |       846 |       767 |       761 |       752 |       741 |       707 |        95 |       748 |
|                    Δ                     |       392 |       339 |       335 |       329 |       323 |       312 |      -292 |       324 |
|              Improvement %               |        86 |        79 |        79 |        78 |        77 |        79 |       -75 |       324 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       424 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       748 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       324 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       324 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       424 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       748 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       324 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       324 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       424 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       748 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       324 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       324 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7947 |      7950 |      7950 |      7950 |      7950 |      7950 |      7950 |       424 |
|                  jbird                   |      6372 |      6373 |      6373 |      6373 |      6373 |      6373 |      6373 |       748 |
|                    Δ                     |     -1575 |     -1577 |     -1577 |     -1577 |     -1577 |     -1577 |     -1577 |       324 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       324 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3031 |      3541 |      3541 |      3556 |      3556 |      3556 |      3556 |       424 |
|                  jbird                   |      2574 |      2574 |      2574 |      3082 |      3082 |      3082 |      3082 |       748 |
|                    Δ                     |      -457 |      -967 |      -967 |      -474 |      -474 |      -474 |      -474 |       324 |
|              Improvement %               |        15 |        27 |        27 |        13 |        13 |        13 |        13 |       324 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        46 |        47 |       424 |
|                  jbird                   |        29 |        29 |        29 |        29 |        29 |        29 |        30 |       748 |
|                    Δ                     |       -16 |       -16 |       -16 |       -16 |       -16 |       -17 |       -17 |       324 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        37 |        36 |       324 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7947 |      7950 |      7950 |      7950 |      7950 |      7950 |      7950 |       424 |
|                  jbird                   |      6372 |      6373 |      6373 |      6373 |      6373 |      6373 |      6373 |       748 |
|                    Δ                     |     -1575 |     -1577 |     -1577 |     -1577 |     -1577 |     -1577 |     -1577 |       324 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       324 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        24 |        24 |        24 |        24 |        24 |        43 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        77 |
|                    Δ                     |       -10 |       -10 |       -11 |       -11 |       -11 |       -11 |       -11 |        34 |
|              Improvement %               |        43 |        43 |        46 |        46 |        46 |        46 |        46 |        34 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        24 |        24 |        24 |        24 |        24 |        43 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        77 |
|                    Δ                     |       -10 |       -10 |       -11 |       -11 |       -11 |       -11 |       -11 |        34 |
|              Improvement %               |        43 |        43 |        46 |        46 |        46 |        46 |        46 |        34 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        43 |        43 |        42 |        42 |        42 |        42 |        43 |
|                  jbird                   |        79 |        77 |        76 |        76 |        75 |        74 |        74 |        77 |
|                    Δ                     |        35 |        34 |        33 |        34 |        33 |        32 |        32 |        34 |
|              Improvement %               |        80 |        79 |        77 |        81 |        79 |        76 |        76 |        34 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        48 |        48 |        48 |        48 |        48 |        48 |        43 |
|                  jbird                   |        46 |        46 |        46 |        46 |        46 |        46 |        46 |        77 |
|                    Δ                     |         2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        34 |
|              Improvement %               |        -5 |         4 |         4 |         4 |         4 |         4 |         4 |        34 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        43 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        34 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        34 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        43 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        34 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        34 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        43 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        77 |
|                    Δ                     |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        34 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |        34 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        37 |        37 |        37 |        37 |        43 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |        77 |
|                    Δ                     |        -5 |        -5 |        -5 |        -7 |        -7 |        -7 |        -7 |        34 |
|              Improvement %               |        14 |        14 |        14 |        19 |        19 |        19 |        19 |        34 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       453 |       453 |       453 |       453 |       453 |       454 |       454 |        43 |
|                  jbird                   |       287 |       288 |       288 |       288 |       288 |       290 |       290 |        77 |
|                    Δ                     |      -166 |      -165 |      -165 |      -165 |      -165 |      -164 |      -164 |        34 |
|              Improvement %               |        37 |        36 |        36 |        36 |        36 |        36 |        36 |        34 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        43 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        77 |
|                    Δ                     |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        34 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |        34 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       277 |       294 |       303 |       309 |       315 |       335 |       362 |      3237 |
|                  jbird                   |       149 |       162 |       166 |       167 |       170 |       188 |       212 |      5806 |
|                    Δ                     |      -128 |      -132 |      -137 |      -142 |      -145 |      -147 |      -150 |      2569 |
|              Improvement %               |        46 |        45 |        45 |        46 |        46 |        44 |        41 |      2569 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       281 |       298 |       306 |       313 |       318 |       338 |       366 |      3237 |
|                  jbird                   |       152 |       165 |       169 |       171 |       174 |       193 |       214 |      5806 |
|                    Δ                     |      -129 |      -133 |      -137 |      -142 |      -144 |      -145 |      -152 |      2569 |
|              Improvement %               |        46 |        45 |        45 |        45 |        45 |        43 |        42 |      2569 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3607 |      3401 |      3305 |      3235 |      3181 |      2991 |      2760 |      3237 |
|                  jbird                   |      6725 |      6191 |      6047 |      5979 |      5875 |      5319 |      4722 |      5806 |
|                    Δ                     |      3118 |      2790 |      2742 |      2744 |      2694 |      2328 |      1962 |      2569 |
|              Improvement %               |        86 |        82 |        83 |        85 |        85 |        78 |        71 |      2569 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      3237 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      5806 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2569 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      2569 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5806 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2569 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2569 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5806 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2569 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2569 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1007 |      1007 |      1008 |      1008 |      1008 |      1008 |      1008 |      3237 |
|                  jbird                   |       818 |       818 |       818 |       820 |       820 |       820 |       820 |      5806 |
|                    Δ                     |      -189 |      -189 |      -190 |      -188 |      -188 |      -188 |      -188 |      2569 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      2569 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       377 |       377 |       426 |       426 |       426 |       426 |       426 |      3237 |
|                  jbird                   |       321 |       321 |       321 |       386 |       386 |       386 |       386 |      5806 |
|                    Δ                     |       -56 |       -56 |      -105 |       -40 |       -40 |       -40 |       -40 |      2569 |
|              Improvement %               |        15 |        15 |        25 |         9 |         9 |         9 |         9 |      2569 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5653 |      5657 |      5661 |      5661 |      5661 |      5779 |      5975 |      3237 |
|                  jbird                   |      3619 |      3619 |      3629 |      3629 |      3629 |      3721 |      3829 |      5806 |
|                    Δ                     |     -2034 |     -2038 |     -2032 |     -2032 |     -2032 |     -2058 |     -2146 |      2569 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      2569 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1007 |      1007 |      1008 |      1008 |      1008 |      1008 |      1008 |      3237 |
|                  jbird                   |       818 |       818 |       818 |       820 |       820 |       820 |       820 |      5806 |
|                    Δ                     |      -189 |      -189 |      -190 |      -188 |      -188 |      -188 |      -188 |      2569 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      2569 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1543 |      1711 |      1742 |      1775 |      1794 |      1850 |      1875 |       571 |
|                  jbird                   |       118 |       129 |       134 |       139 |       142 |       155 |       258 |      7091 |
|                    Δ                     |     -1425 |     -1582 |     -1608 |     -1636 |     -1652 |     -1695 |     -1617 |      6520 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        86 |      6520 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1549 |      1716 |      1747 |      1780 |      1799 |      1859 |      1879 |       571 |
|                  jbird                   |       121 |       133 |       137 |       143 |       146 |       160 |       248 |      7091 |
|                    Δ                     |     -1428 |     -1583 |     -1610 |     -1637 |     -1653 |     -1699 |     -1631 |      6520 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        91 |        87 |      6520 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       648 |       584 |       574 |       564 |       558 |       541 |       533 |       571 |
|                  jbird                   |      8502 |      7747 |      7479 |      7175 |      7047 |      6455 |      3877 |      7091 |
|                    Δ                     |      7854 |      7163 |      6905 |      6611 |      6489 |      5914 |      3344 |      6520 |
|              Improvement %               |      1212 |      1227 |      1203 |      1172 |      1163 |      1093 |       627 |      6520 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        16 |        16 |        16 |        16 |       571 |
|                  jbird                   |        14 |        14 |        14 |        15 |        15 |        15 |        15 |      7091 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      6520 |
|              Improvement %               |         0 |         7 |         7 |         6 |         6 |         6 |         6 |      6520 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       571 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7091 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6520 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6520 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       571 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7091 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6520 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6520 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10029 |     10029 |     10029 |     10029 |     10029 |     10029 |     10029 |       571 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7091 |
|                    Δ                     |    -10014 |    -10014 |    -10014 |    -10014 |    -10014 |    -10014 |    -10014 |      6520 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      6520 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1566 |      1566 |      1566 |      1566 |      1566 |      1566 |      1566 |       571 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      7091 |
|                    Δ                     |     -1179 |     -1179 |     -1179 |     -1179 |     -1179 |     -1179 |     -1179 |      6520 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      6520 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     46548 |     46563 |     46563 |     46563 |     46596 |     46793 |     47565 |       571 |
|                  jbird                   |      2782 |      2783 |      2783 |      2783 |      2783 |      2814 |      2922 |      7091 |
|                    Δ                     |    -43766 |    -43780 |    -43780 |    -43780 |    -43813 |    -43979 |    -44643 |      6520 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      6520 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10029 |     10029 |     10029 |     10029 |     10029 |     10029 |     10029 |       571 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7091 |
|                    Δ                     |    -10014 |    -10014 |    -10014 |    -10014 |    -10014 |    -10014 |    -10014 |      6520 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      6520 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     45690 |     46301 |     46498 |     46891 |     47350 |     56774 |     56774 |        22 |
|                  jbird                   |      9129 |      9478 |      9560 |      9626 |      9716 |      9806 |      9812 |       105 |
|                    Δ                     |    -36561 |    -36823 |    -36938 |    -37265 |    -37634 |    -46968 |    -46962 |        83 |
|              Improvement %               |        80 |        80 |        79 |        79 |        79 |        83 |        83 |        83 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     45716 |     46301 |     46531 |     46891 |     47383 |     56809 |     56809 |        22 |
|                  jbird                   |      9132 |      9495 |      9576 |      9642 |      9724 |      9822 |      9823 |       105 |
|                    Δ                     |    -36584 |    -36806 |    -36955 |    -37249 |    -37659 |    -46987 |    -46986 |        83 |
|              Improvement %               |        80 |        79 |        79 |        79 |        79 |        83 |        83 |        83 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        22 |        22 |        22 |        21 |        21 |        18 |        18 |        22 |
|                  jbird                   |       110 |       106 |       105 |       104 |       103 |       102 |       102 |       105 |
|                    Δ                     |        88 |        84 |        83 |        83 |        82 |        84 |        84 |        83 |
|              Improvement %               |       400 |       382 |       377 |       395 |       390 |       467 |       467 |        83 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        46 |        46 |        46 |        46 |        46 |        46 |        22 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       105 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        83 |
|              Improvement %               |        18 |        17 |        17 |        17 |        17 |        17 |        17 |        83 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       435 |       435 |       435 |       435 |       435 |       435 |       435 |        22 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       105 |
|                    Δ                     |      -375 |      -375 |      -375 |      -375 |      -375 |      -375 |      -375 |        83 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        86 |        86 |        83 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        22 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       105 |
|                    Δ                     |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |        83 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |        83 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1190 |      1191 |      1191 |      1191 |      1191 |      1192 |      1192 |        22 |
|                  jbird                   |       230 |       230 |       230 |       230 |       230 |       230 |       231 |       105 |
|                    Δ                     |      -960 |      -961 |      -961 |      -961 |      -961 |      -962 |      -961 |        83 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |        83 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       435 |       435 |       435 |       435 |       435 |       435 |       435 |        22 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       105 |
|                    Δ                     |      -375 |      -375 |      -375 |      -375 |      -375 |      -375 |      -375 |        83 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        86 |        86 |        83 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1015 |      1123 |      1135 |      1143 |      1155 |      1206 |      1253 |       877 |
|                  jbird                   |        98 |       105 |       111 |       114 |       116 |       129 |       159 |      8544 |
|                    Δ                     |      -917 |     -1018 |     -1024 |     -1029 |     -1039 |     -1077 |     -1094 |      7667 |
|              Improvement %               |        90 |        91 |        90 |        90 |        90 |        89 |        87 |      7667 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1019 |      1127 |      1139 |      1147 |      1160 |      1210 |      1258 |       877 |
|                  jbird                   |       101 |       109 |       114 |       118 |       120 |       133 |       164 |      8544 |
|                    Δ                     |      -918 |     -1018 |     -1025 |     -1029 |     -1040 |     -1077 |     -1094 |      7667 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        87 |      7667 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       985 |       890 |       882 |       875 |       866 |       829 |       798 |       877 |
|                  jbird                   |     10213 |      9503 |      9031 |      8759 |      8591 |      7775 |      6303 |      8544 |
|                    Δ                     |      9228 |      8613 |      8149 |      7884 |      7725 |      6946 |      5505 |      7667 |
|              Improvement %               |       937 |       968 |       924 |       901 |       892 |       838 |       690 |      7667 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       877 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      8544 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7667 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7667 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       877 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8544 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7667 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7667 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       877 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8544 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7667 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7667 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |       877 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      8544 |
|                    Δ                     |     -7113 |     -7113 |     -7113 |     -7113 |     -7113 |     -7113 |     -7113 |      7667 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      7667 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1102 |      1102 |      1102 |      1102 |      1102 |      1102 |      1102 |       877 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      8544 |
|                    Δ                     |      -699 |      -699 |      -699 |      -699 |      -699 |      -699 |      -699 |      7667 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |      7667 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     28698 |     28705 |     28705 |     28705 |     28738 |     28836 |     29694 |       877 |
|                  jbird                   |      2094 |      2094 |      2094 |      2094 |      2094 |      2126 |      2234 |      8544 |
|                    Δ                     |    -26604 |    -26611 |    -26611 |    -26611 |    -26644 |    -26710 |    -27460 |      7667 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |      7667 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |       877 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      8544 |
|                    Δ                     |     -7113 |     -7113 |     -7113 |     -7113 |     -7113 |     -7113 |     -7113 |      7667 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      7667 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       649 |       718 |       726 |       732 |       742 |       814 |       833 |      1362 |
|                  jbird                   |       106 |       115 |       120 |       123 |       126 |       144 |       177 |      7863 |
|                    Δ                     |      -543 |      -603 |      -606 |      -609 |      -616 |      -670 |      -656 |      6501 |
|              Improvement %               |        84 |        84 |        83 |        83 |        83 |        82 |        79 |      6501 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       652 |       722 |       729 |       736 |       746 |       818 |       836 |      1362 |
|                  jbird                   |       110 |       119 |       123 |       127 |       130 |       148 |       182 |      7863 |
|                    Δ                     |      -542 |      -603 |      -606 |      -609 |      -616 |      -670 |      -654 |      6501 |
|              Improvement %               |        83 |        84 |        83 |        83 |        83 |        82 |        78 |      6501 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1541 |      1394 |      1379 |      1367 |      1348 |      1229 |      1201 |      1362 |
|                  jbird                   |      9397 |      8679 |      8359 |      8115 |      7927 |      6967 |      5644 |      7863 |
|                    Δ                     |      7856 |      7285 |      6980 |      6748 |      6579 |      5738 |      4443 |      6501 |
|              Improvement %               |       510 |       523 |       506 |       494 |       488 |       467 |       370 |      6501 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1362 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      7863 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6501 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6501 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1362 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7863 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6501 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6501 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1362 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7863 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6501 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6501 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4943 |      4943 |      4943 |      4943 |      4943 |      4943 |      4943 |      1362 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7863 |
|                    Δ                     |     -4928 |     -4928 |     -4928 |     -4928 |     -4928 |     -4928 |     -4928 |      6501 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      6501 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       643 |       643 |       643 |       643 |       643 |       643 |       643 |      1362 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      7863 |
|                    Δ                     |      -430 |      -430 |      -430 |      -430 |      -430 |      -430 |      -430 |      6501 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        67 |      6501 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17473 |     17482 |     17482 |     17498 |     17514 |     17547 |     18217 |      1362 |
|                  jbird                   |      2405 |      2406 |      2406 |      2406 |      2406 |      2435 |      2575 |      7863 |
|                    Δ                     |    -15068 |    -15076 |    -15076 |    -15092 |    -15108 |    -15112 |    -15642 |      6501 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        86 |        86 |      6501 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4943 |      4943 |      4943 |      4943 |      4943 |      4943 |      4943 |      1362 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7863 |
|                    Δ                     |     -4928 |     -4928 |     -4928 |     -4928 |     -4928 |     -4928 |     -4928 |      6501 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      6501 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    112500 |    112959 |    113151 |    113919 |    117567 |    140543 |    160958 |      8251 |
|                  jbird                   |      8458 |      9631 |      9751 |      9839 |      9959 |     12423 |     37042 |     60733 |
|                    Δ                     |   -104042 |   -103328 |   -103400 |   -104080 |   -107608 |   -128120 |   -123916 |     52482 |
|              Improvement %               |        92 |        91 |        91 |        91 |        92 |        91 |        77 |     52482 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       116 |       116 |       116 |       117 |       121 |       145 |       165 |      8251 |
|                  jbird                   |        12 |        13 |        13 |        13 |        14 |        17 |        34 |     60733 |
|                    Δ                     |      -104 |      -103 |      -103 |      -104 |      -107 |      -128 |      -131 |     52482 |
|              Improvement %               |        90 |        89 |        89 |        89 |        88 |        88 |        79 |     52482 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8889 |      8855 |      8847 |      8783 |      8511 |      7123 |      6213 |      8251 |
|                  jbird                   |    118231 |    103935 |    102591 |    101759 |    100479 |     80575 |     26996 |     60733 |
|                    Δ                     |    109342 |     95080 |     93744 |     92976 |     91968 |     73452 |     20783 |     52482 |
|              Improvement %               |      1230 |      1074 |      1060 |      1059 |      1081 |      1031 |       335 |     52482 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      8251 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     60733 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     52482 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |     52482 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8251 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     60733 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     52482 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     52482 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8251 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     60733 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     52482 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     52482 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      8251 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     60733 |
|                    Δ                     |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     52482 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |     52482 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       243 |       243 |       243 |       243 |       243 |       243 |       243 |      8251 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     60733 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     52482 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     52482 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1348 |      1349 |      1349 |      1349 |      1349 |      1378 |      1488 |      8251 |
|                  jbird                   |       153 |       166 |       166 |       167 |       167 |       167 |       215 |     60733 |
|                    Δ                     |     -1195 |     -1183 |     -1183 |     -1182 |     -1182 |     -1211 |     -1273 |     52482 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        86 |     52482 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      8251 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     60733 |
|                    Δ                     |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     52482 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |     52482 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3205 |      3385 |      3400 |      3424 |      3455 |      3564 |      3585 |       293 |
|                  jbird                   |      1846 |      1988 |      2002 |      2013 |      2032 |      2105 |      2150 |       498 |
|                    Δ                     |     -1359 |     -1397 |     -1398 |     -1411 |     -1423 |     -1459 |     -1435 |       205 |
|              Improvement %               |        42 |        41 |        41 |        41 |        41 |        41 |        40 |       205 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3216 |      3389 |      3406 |      3430 |      3459 |      3568 |      3590 |       293 |
|                  jbird                   |      1855 |      1993 |      2006 |      2018 |      2038 |      2109 |      2154 |       498 |
|                    Δ                     |     -1361 |     -1396 |     -1400 |     -1412 |     -1421 |     -1459 |     -1436 |       205 |
|              Improvement %               |        42 |        41 |        41 |        41 |        41 |        41 |        40 |       205 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       312 |       296 |       294 |       292 |       290 |       281 |       279 |       293 |
|                  jbird                   |       542 |       503 |       500 |       497 |       492 |       475 |       465 |       498 |
|                    Δ                     |       230 |       207 |       206 |       205 |       202 |       194 |       186 |       205 |
|              Improvement %               |        74 |        70 |        70 |        70 |        70 |        69 |        67 |       205 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       293 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       498 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       498 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       498 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8786 |      8787 |      8787 |      8787 |      8787 |      8787 |      8787 |       293 |
|                  jbird                   |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       498 |
|                    Δ                     |      -842 |      -843 |      -843 |      -843 |      -843 |      -843 |      -843 |       205 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       205 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5116 |      5133 |      5133 |      5133 |      5133 |      5133 |      5133 |       293 |
|                  jbird                   |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |       498 |
|                    Δ                     |     -1531 |     -1548 |     -1548 |     -1548 |     -1548 |     -1548 |     -1548 |       205 |
|              Improvement %               |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       205 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        61 |        61 |        61 |        61 |        61 |        62 |        62 |       293 |
|                  jbird                   |        39 |        39 |        39 |        39 |        39 |        41 |        41 |       498 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       205 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        34 |        34 |       205 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8786 |      8787 |      8787 |      8787 |      8787 |      8787 |      8787 |       293 |
|                  jbird                   |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       498 |
|                    Δ                     |      -842 |      -843 |      -843 |      -843 |      -843 |      -843 |      -843 |       205 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       205 |

<p>
</details>

