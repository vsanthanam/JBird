
## Comparing results between 'foundation' and 'jbird'

```
Host 'Kepler.local' with 15 'arm64' processors with 24 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## DecodeBenchmarks

### Decode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3405 |      3514 |      3547 |      3586 |      3617 |      4012 |      4234 |       281 |
|                  jbird                   |      2141 |      2300 |      2327 |      2351 |      2378 |      2959 |      7466 |       423 |
|                    Δ                     |     -1264 |     -1214 |     -1220 |     -1235 |     -1239 |     -1053 |      3232 |       142 |
|              Improvement %               |        37 |        35 |        34 |        34 |        34 |        26 |       -76 |       142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3407 |      3514 |      3547 |      3590 |      3617 |      4018 |      4239 |       281 |
|                  jbird                   |      2142 |      2300 |      2329 |      2353 |      2380 |      2814 |      3294 |       423 |
|                    Δ                     |     -1265 |     -1214 |     -1218 |     -1237 |     -1237 |     -1204 |      -945 |       142 |
|              Improvement %               |        37 |        35 |        34 |        34 |        34 |        30 |        22 |       142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       294 |       285 |       282 |       279 |       277 |       249 |       236 |       281 |
|                  jbird                   |       467 |       435 |       430 |       426 |       421 |       338 |       134 |       423 |
|                    Δ                     |       173 |       150 |       148 |       147 |       144 |        89 |      -102 |       142 |
|              Improvement %               |        59 |        53 |        52 |        53 |        52 |        36 |       -43 |       142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        27 |        28 |        28 |        28 |        28 |        28 |        28 |       281 |
|                  jbird                   |        28 |        29 |        29 |        29 |        29 |        29 |        29 |       423 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       142 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       281 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       423 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       281 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       423 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       281 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       423 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       142 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       281 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       423 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       142 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       105 |       105 |       105 |       105 |       105 |       107 |       107 |       281 |
|                  jbird                   |        67 |        67 |        67 |        67 |        68 |        68 |        68 |       423 |
|                    Δ                     |       -38 |       -38 |       -38 |       -38 |       -37 |       -39 |       -39 |       142 |
|              Improvement %               |        36 |        36 |        36 |        36 |        35 |        36 |        36 |       142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       281 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       423 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       142 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       142 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       922 |       933 |       950 |      1007 |      1032 |      1083 |      1058 |
|                  jbird                   |       545 |       590 |       596 |       605 |       612 |       631 |      6603 |      1656 |
|                    Δ                     |      -314 |      -332 |      -337 |      -345 |      -395 |      -401 |      5520 |       598 |
|              Improvement %               |        37 |        36 |        36 |        36 |        39 |        39 |      -510 |       598 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       860 |       924 |       935 |       951 |      1006 |      1032 |      1085 |      1058 |
|                  jbird                   |       547 |       591 |       598 |       606 |       612 |       626 |       666 |      1656 |
|                    Δ                     |      -313 |      -333 |      -337 |      -345 |      -394 |      -406 |      -419 |       598 |
|              Improvement %               |        36 |        36 |        36 |        36 |        39 |        39 |        39 |       598 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1165 |      1085 |      1072 |      1053 |       994 |       969 |       923 |      1058 |
|                  jbird                   |      1834 |      1696 |      1679 |      1654 |      1636 |      1586 |       151 |      1656 |
|                    Δ                     |       669 |       611 |       607 |       601 |       642 |       617 |      -772 |       598 |
|              Improvement %               |        57 |        56 |        57 |        57 |        65 |        64 |       -84 |       598 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1058 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |      1656 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       598 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       598 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1058 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1656 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1058 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1656 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1058 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1656 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       598 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       598 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1058 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1656 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       598 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       598 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1058 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |      1656 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |       -10 |       -10 |       598 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        37 |        37 |       598 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1058 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1656 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       598 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       598 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1761 |      1843 |      1864 |      1883 |      1922 |      2048 |      2133 |       535 |
|                  jbird                   |      1115 |      1193 |      1213 |      1232 |      1249 |      1276 |      7278 |       818 |
|                    Δ                     |      -646 |      -650 |      -651 |      -651 |      -673 |      -772 |      5145 |       283 |
|              Improvement %               |        37 |        35 |        35 |        35 |        35 |        38 |      -241 |       283 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1763 |      1845 |      1864 |      1883 |      1925 |      2051 |      2134 |       535 |
|                  jbird                   |      1116 |      1194 |      1214 |      1233 |      1249 |      1277 |      1332 |       818 |
|                    Δ                     |      -647 |      -651 |      -650 |      -650 |      -676 |      -774 |      -802 |       283 |
|              Improvement %               |        37 |        35 |        35 |        35 |        35 |        38 |        38 |       283 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       568 |       543 |       537 |       531 |       520 |       489 |       469 |       535 |
|                  jbird                   |       897 |       838 |       824 |       812 |       801 |       784 |       137 |       818 |
|                    Δ                     |       329 |       295 |       287 |       281 |       281 |       295 |      -332 |       283 |
|              Improvement %               |        58 |        54 |        53 |        53 |        54 |        60 |       -71 |       283 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       535 |
|                  jbird                   |        27 |        28 |        28 |        28 |        28 |        28 |        28 |       818 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       283 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       283 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       818 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       283 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       283 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       818 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       283 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       283 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       535 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       818 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       283 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       283 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       535 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       818 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       283 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       283 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        52 |        52 |        52 |        53 |        54 |       535 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       818 |
|                    Δ                     |       -19 |       -18 |       -18 |       -18 |       -18 |       -19 |       -20 |       283 |
|              Improvement %               |        37 |        35 |        35 |        35 |        35 |        36 |        37 |       283 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       535 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       818 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       283 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       283 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        19 |        19 |        20 |        20 |        55 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        13 |        13 |        84 |
|                    Δ                     |        -6 |        -6 |        -6 |        -7 |        -7 |        -7 |        -7 |        29 |
|              Improvement %               |        33 |        33 |        33 |        37 |        37 |        35 |        35 |        29 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        19 |        19 |        20 |        20 |        55 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        13 |        13 |        84 |
|                    Δ                     |        -6 |        -6 |        -6 |        -7 |        -7 |        -7 |        -7 |        29 |
|              Improvement %               |        33 |        33 |        33 |        37 |        37 |        35 |        35 |        29 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        55 |        55 |        54 |        53 |        51 |        51 |        55 |
|                  jbird                   |        86 |        85 |        83 |        83 |        82 |        78 |        78 |        84 |
|                    Δ                     |        30 |        30 |        28 |        29 |        29 |        27 |        27 |        29 |
|              Improvement %               |        54 |        55 |        51 |        54 |        55 |        53 |        53 |        29 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        37 |        39 |        39 |        39 |        39 |        39 |        39 |        55 |
|                  jbird                   |        40 |        43 |        43 |        43 |        43 |        43 |        43 |        84 |
|                    Δ                     |         3 |         4 |         4 |         4 |         4 |         4 |         4 |        29 |
|              Improvement %               |        -8 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        29 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        84 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        84 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        55 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        84 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        29 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        29 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        55 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        84 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        29 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        29 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       523 |       523 |       523 |       523 |       523 |       526 |       526 |        55 |
|                  jbird                   |       334 |       334 |       335 |       336 |       337 |       339 |       339 |        84 |
|                    Δ                     |      -189 |      -189 |      -188 |      -187 |      -186 |      -187 |      -187 |        29 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |        29 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        55 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        84 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        29 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        29 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       208 |       226 |       232 |       239 |       257 |       279 |       299 |      4182 |
|                  jbird                   |       140 |       152 |       153 |       158 |       165 |       180 |       220 |      6293 |
|                    Δ                     |       -68 |       -74 |       -79 |       -81 |       -92 |       -99 |       -79 |      2111 |
|              Improvement %               |        33 |        33 |        34 |        34 |        36 |        35 |        26 |      2111 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       227 |       234 |       241 |       257 |       281 |       300 |      4182 |
|                  jbird                   |       141 |       153 |       155 |       160 |       167 |       176 |       214 |      6293 |
|                    Δ                     |       -69 |       -74 |       -79 |       -81 |       -90 |      -105 |       -86 |      2111 |
|              Improvement %               |        33 |        33 |        34 |        34 |        35 |        37 |        29 |      2111 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4802 |      4431 |      4315 |      4183 |      3897 |      3581 |      3339 |      4182 |
|                  jbird                   |      7156 |      6603 |      6523 |      6327 |      6059 |      5551 |      4538 |      6293 |
|                    Δ                     |      2354 |      2172 |      2208 |      2144 |      2162 |      1970 |      1199 |      2111 |
|              Improvement %               |        49 |        49 |        51 |        51 |        55 |        55 |        36 |      2111 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      4182 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      6293 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2111 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |      2111 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4182 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2111 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2111 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4182 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2111 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2111 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4182 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6293 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2111 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2111 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4182 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6293 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2111 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2111 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6584 |      6586 |      6586 |      6586 |      6590 |      6705 |      6799 |      4182 |
|                  jbird                   |      4236 |      4248 |      4264 |      4264 |      4264 |      4309 |      4338 |      6293 |
|                    Δ                     |     -2348 |     -2338 |     -2322 |     -2322 |     -2326 |     -2396 |     -2461 |      2111 |
|              Improvement %               |        36 |        35 |        35 |        35 |        35 |        36 |        36 |      2111 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4182 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6293 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2111 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2111 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1215 |      1261 |      1278 |      1293 |      1316 |      1375 |      1416 |       779 |
|                  jbird                   |        83 |        89 |        92 |        94 |        96 |       108 |       134 |     10464 |
|                    Δ                     |     -1132 |     -1172 |     -1186 |     -1199 |     -1220 |     -1267 |     -1282 |      9685 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        92 |        91 |      9685 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1217 |      1263 |      1279 |      1295 |      1317 |      1376 |      1419 |       779 |
|                  jbird                   |        85 |        91 |        94 |        95 |        98 |       107 |       137 |     10464 |
|                    Δ                     |     -1132 |     -1172 |     -1185 |     -1200 |     -1219 |     -1269 |     -1282 |      9685 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        92 |        90 |      9685 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       823 |       793 |       783 |       773 |       761 |       727 |       706 |       779 |
|                  jbird                   |     12036 |     11191 |     10823 |     10671 |     10423 |      9231 |      7486 |     10464 |
|                    Δ                     |     11213 |     10398 |     10040 |      9898 |      9662 |      8504 |      6780 |      9685 |
|              Improvement %               |      1362 |      1311 |      1282 |      1280 |      1270 |      1170 |       960 |      9685 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       779 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |     10464 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9685 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9685 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       779 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9685 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9685 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       779 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9685 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9685 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       779 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     10464 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9685 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9685 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       779 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |     10464 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      9685 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      9685 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     41359 |     41386 |     41386 |     41386 |     41386 |     42041 |     42204 |       779 |
|                  jbird                   |      2709 |      2710 |      2710 |      2710 |      2710 |      2726 |      2961 |     10464 |
|                    Δ                     |    -38650 |    -38676 |    -38676 |    -38676 |    -38676 |    -39315 |    -39243 |      9685 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        94 |        93 |      9685 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       779 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     10464 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9685 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9685 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     30551 |     31080 |     31982 |     32293 |     32522 |     33133 |     33133 |        32 |
|                  jbird                   |      8658 |      9003 |      9110 |      9208 |      9306 |      9503 |      9581 |       110 |
|                    Δ                     |    -21893 |    -22077 |    -22872 |    -23085 |    -23216 |    -23630 |    -23552 |        78 |
|              Improvement %               |        72 |        71 |        72 |        71 |        71 |        71 |        71 |        78 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     30533 |     31064 |     31965 |     32260 |     32506 |     33120 |     33120 |        32 |
|                  jbird                   |      8651 |      9003 |      9101 |      9208 |      9298 |      9511 |      9576 |       110 |
|                    Δ                     |    -21882 |    -22061 |    -22864 |    -23052 |    -23208 |    -23609 |    -23544 |        78 |
|              Improvement %               |        72 |        71 |        72 |        71 |        71 |        71 |        71 |        78 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        32 |        31 |        31 |        31 |        30 |        30 |        32 |
|                  jbird                   |       116 |       111 |       110 |       109 |       107 |       105 |       104 |       110 |
|                    Δ                     |        83 |        79 |        79 |        78 |        76 |        75 |        74 |        78 |
|              Improvement %               |       252 |       247 |       255 |       252 |       245 |       250 |       247 |        78 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        34 |        34 |        34 |        34 |        34 |        32 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       110 |
|                    Δ                     |         2 |         4 |         4 |         4 |         4 |         4 |         4 |        78 |
|              Improvement %               |        -6 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        78 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        32 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        32 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        32 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       110 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        78 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        78 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        32 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       110 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        78 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        78 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       922 |       922 |       922 |       922 |       922 |       923 |       923 |        32 |
|                  jbird                   |       274 |       274 |       274 |       274 |       274 |       278 |       279 |       110 |
|                    Δ                     |      -648 |      -648 |      -648 |      -648 |      -648 |      -645 |      -644 |        78 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        70 |        70 |        78 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        32 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       110 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        78 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        78 |

<p>
</details>

### Decode (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4793 |      4993 |      5075 |      5198 |      5243 |      5571 |      5666 |       197 |
|                  jbird                   |      3967 |      4071 |      4104 |      4135 |      4168 |      4354 |      4514 |       244 |
|                    Δ                     |      -826 |      -922 |      -971 |     -1063 |     -1075 |     -1217 |     -1152 |        47 |
|              Improvement %               |        17 |        18 |        19 |        20 |        21 |        22 |        20 |        47 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4800 |      4989 |      5075 |      5194 |      5243 |      5562 |      5674 |       197 |
|                  jbird                   |      3960 |      4071 |      4104 |      4135 |      4166 |      4358 |      4516 |       244 |
|                    Δ                     |      -840 |      -918 |      -971 |     -1059 |     -1077 |     -1204 |     -1158 |        47 |
|              Improvement %               |        18 |        18 |        19 |        20 |        21 |        22 |        20 |        47 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       209 |       200 |       197 |       193 |       191 |       180 |       176 |       197 |
|                  jbird                   |       252 |       246 |       244 |       242 |       240 |       230 |       222 |       244 |
|                    Δ                     |        43 |        46 |        47 |        49 |        49 |        50 |        46 |        47 |
|              Improvement %               |        21 |        23 |        24 |        25 |        26 |        28 |        26 |        47 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        29 |        29 |        29 |        29 |        29 |        29 |       197 |
|                  jbird                   |        28 |        30 |        30 |        30 |        30 |        30 |        30 |       244 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |        47 |
|              Improvement %               |        -8 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        47 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       244 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        47 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        47 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       244 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        47 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        47 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       197 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       244 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        47 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        47 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6306 |      6306 |      6306 |      6306 |      6306 |      6306 |      6306 |       197 |
|                  jbird                   |      6850 |      6850 |      6850 |      6850 |      6850 |      6850 |      6850 |       244 |
|                    Δ                     |       544 |       544 |       544 |       544 |       544 |       544 |       544 |        47 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        47 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       140 |       140 |       140 |       140 |       140 |       142 |       143 |       197 |
|                  jbird                   |       104 |       104 |       104 |       104 |       104 |       105 |       106 |       244 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -36 |       -37 |       -37 |        47 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        26 |        47 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       197 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       244 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        47 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        47 |

<p>
</details>

### Decode (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1331 |      1430 |      1450 |      1477 |      1616 |      1657 |      1674 |       678 |
|                  jbird                   |       316 |       338 |       345 |       353 |       368 |       407 |       504 |      2846 |
|                    Δ                     |     -1015 |     -1092 |     -1105 |     -1124 |     -1248 |     -1250 |     -1170 |      2168 |
|              Improvement %               |        76 |        76 |        76 |        76 |        77 |        75 |        70 |      2168 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1333 |      1432 |      1451 |      1478 |      1618 |      1658 |      1675 |       678 |
|                  jbird                   |       317 |       339 |       346 |       355 |       368 |       409 |       510 |      2846 |
|                    Δ                     |     -1016 |     -1093 |     -1105 |     -1123 |     -1250 |     -1249 |     -1165 |      2168 |
|              Improvement %               |        76 |        76 |        76 |        76 |        77 |        75 |        70 |      2168 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       751 |       700 |       690 |       678 |       619 |       604 |       597 |       678 |
|                  jbird                   |      3167 |      2963 |      2903 |      2831 |      2719 |      2459 |      1984 |      2846 |
|                    Δ                     |      2416 |      2263 |      2213 |      2153 |      2100 |      1855 |      1387 |      2168 |
|              Improvement %               |       322 |       323 |       321 |       318 |       339 |       307 |       232 |      2168 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       678 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      2846 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2168 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2846 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2168 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2846 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2168 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |       678 |
|                  jbird                   |       916 |       916 |       916 |       916 |       916 |       916 |       916 |      2846 |
|                    Δ                     |     -5381 |     -5381 |     -5381 |     -5381 |     -5381 |     -5381 |     -5381 |      2168 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        85 |      2168 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       823 |       823 |       823 |       823 |       823 |       823 |       823 |       678 |
|                  jbird                   |       292 |       292 |       292 |       292 |       292 |       292 |       292 |      2846 |
|                    Δ                     |      -531 |      -531 |      -531 |      -531 |      -531 |      -531 |      -531 |      2168 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |      2168 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     35857 |     35881 |     35881 |     35881 |     35881 |     35946 |     35948 |       678 |
|                  jbird                   |      7589 |      7590 |      7590 |      7590 |      7590 |      7610 |      7622 |      2846 |
|                    Δ                     |    -28268 |    -28291 |    -28291 |    -28291 |    -28291 |    -28336 |    -28326 |      2168 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        79 |      2168 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |       678 |
|                  jbird                   |       916 |       916 |       916 |       916 |       916 |       916 |       916 |      2846 |
|                    Δ                     |     -5381 |     -5381 |     -5381 |     -5381 |     -5381 |     -5381 |     -5381 |      2168 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        85 |      2168 |

<p>
</details>

### Decode (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5655 |      5755 |      5800 |      5878 |      6083 |      6218 |      6223 |       171 |
|                  jbird                   |      3744 |      3891 |      3936 |      3973 |      4563 |      5120 |      5271 |       248 |
|                    Δ                     |     -1911 |     -1864 |     -1864 |     -1905 |     -1520 |     -1098 |      -952 |        77 |
|              Improvement %               |        34 |        32 |        32 |        32 |        25 |        18 |        15 |        77 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5649 |      5751 |      5800 |      5874 |      6074 |      6222 |      6229 |       171 |
|                  jbird                   |      3738 |      3885 |      3938 |      3973 |      4555 |      5124 |      5277 |       248 |
|                    Δ                     |     -1911 |     -1866 |     -1862 |     -1901 |     -1519 |     -1098 |      -952 |        77 |
|              Improvement %               |        34 |        32 |        32 |        32 |        25 |        18 |        15 |        77 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       177 |       174 |       173 |       170 |       164 |       161 |       161 |       171 |
|                  jbird                   |       267 |       257 |       254 |       252 |       219 |       195 |       190 |       248 |
|                    Δ                     |        90 |        83 |        81 |        82 |        55 |        34 |        29 |        77 |
|              Improvement %               |        51 |        48 |        47 |        48 |        34 |        21 |        18 |        77 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        29 |        29 |        29 |        29 |        29 |        29 |       171 |
|                  jbird                   |        28 |        30 |        30 |        30 |        30 |        30 |        30 |       248 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |        77 |
|              Improvement %               |        -8 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        77 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       171 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       248 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       171 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       248 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       171 |
|                  jbird                   |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       248 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5357 |      5357 |      5357 |      5357 |      5357 |      5357 |      5357 |       171 |
|                  jbird                   |      4480 |      4480 |      4480 |      4480 |      4480 |      4480 |      4480 |       248 |
|                    Δ                     |      -877 |      -877 |      -877 |      -877 |      -877 |      -877 |      -877 |        77 |
|              Improvement %               |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        77 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       142 |       142 |       142 |       142 |       142 |       145 |       146 |       171 |
|                  jbird                   |        82 |        82 |        82 |        82 |        82 |        83 |        84 |       248 |
|                    Δ                     |       -60 |       -60 |       -60 |       -60 |       -60 |       -62 |       -62 |        77 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        43 |        42 |        77 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       171 |
|                  jbird                   |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       248 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       748 |       808 |       859 |       904 |       934 |      1029 |      1049 |      1155 |
|                  jbird                   |        65 |        71 |        73 |        74 |        75 |        82 |       300 |     13108 |
|                    Δ                     |      -683 |      -737 |      -786 |      -830 |      -859 |      -947 |      -749 |     11953 |
|              Improvement %               |        91 |        91 |        92 |        92 |        92 |        92 |        71 |     11953 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       750 |       809 |       860 |       905 |       936 |      1030 |      1043 |      1155 |
|                  jbird                   |        67 |        73 |        75 |        76 |        77 |        84 |       178 |     13108 |
|                    Δ                     |      -683 |      -736 |      -785 |      -829 |      -859 |      -946 |      -865 |     11953 |
|              Improvement %               |        91 |        91 |        91 |        92 |        92 |        92 |        83 |     11953 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1336 |      1238 |      1164 |      1107 |      1070 |       972 |       953 |      1155 |
|                  jbird                   |     15306 |     14039 |     13695 |     13543 |     13263 |     12167 |      3335 |     13108 |
|                    Δ                     |     13970 |     12801 |     12531 |     12436 |     12193 |     11195 |      2382 |     11953 |
|              Improvement %               |      1046 |      1034 |      1077 |      1123 |      1140 |      1152 |       250 |     11953 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      1155 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |     13108 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     11953 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     11953 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1155 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13108 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11953 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11953 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1155 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13108 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11953 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11953 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1155 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13108 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11953 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11953 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1155 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     13108 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |     11953 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     11953 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     24772 |     24773 |     24773 |     24773 |     24789 |     25166 |     25277 |      1155 |
|                  jbird                   |      1994 |      1995 |      1995 |      1995 |      1995 |      2010 |      2159 |     13108 |
|                    Δ                     |    -22778 |    -22778 |    -22778 |    -22778 |    -22794 |    -23156 |    -23118 |     11953 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     11953 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1155 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13108 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11953 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11953 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       415 |       465 |       487 |       504 |       546 |       567 |       596 |      2025 |
|                  jbird                   |        44 |        48 |        48 |        49 |        50 |        57 |        96 |     19303 |
|                    Δ                     |      -371 |      -417 |      -439 |      -455 |      -496 |      -510 |      -500 |     17278 |
|              Improvement %               |        89 |        90 |        90 |        90 |        91 |        90 |        84 |     17278 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       417 |       467 |       488 |       505 |       548 |       568 |       598 |      2025 |
|                  jbird                   |        46 |        49 |        50 |        51 |        52 |        59 |       100 |     19303 |
|                    Δ                     |      -371 |      -418 |      -438 |      -454 |      -496 |      -509 |      -498 |     17278 |
|              Improvement %               |        89 |        90 |        90 |        90 |        91 |        90 |        83 |     17278 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2407 |      2151 |      2057 |      1984 |      1832 |      1765 |      1677 |      2025 |
|                  jbird                   |     22535 |     20975 |     20751 |     20447 |     19903 |     17583 |     10372 |     19303 |
|                    Δ                     |     20128 |     18824 |     18694 |     18463 |     18071 |     15818 |      8695 |     17278 |
|              Improvement %               |       836 |       875 |       909 |       931 |       986 |       896 |       518 |     17278 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      2025 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |     19303 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     17278 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     17278 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2025 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17278 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2025 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17278 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2025 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     19303 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     17278 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     17278 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2025 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     19303 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     17278 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     17278 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12627 |     12632 |     12632 |     12632 |     12640 |     12820 |     12898 |      2025 |
|                  jbird                   |      1303 |      1304 |      1304 |      1304 |      1304 |      1310 |      1410 |     19303 |
|                    Δ                     |    -11324 |    -11328 |    -11328 |    -11328 |    -11336 |    -11510 |    -11488 |     17278 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     17278 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2025 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     19303 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     17278 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     17278 |

<p>
</details>

### Decode (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8416 |      9215 |      9463 |      9631 |     10087 |     10839 |    101042 |     77500 |
|                  jbird                   |      8666 |      9671 |      9919 |     10167 |     10375 |     10919 |     42333 |     75793 |
|                    Δ                     |       250 |       456 |       456 |       536 |       288 |        80 |    -58709 |     -1707 |
|              Improvement %               |        -3 |        -5 |        -5 |        -6 |        -3 |        -1 |        58 |     -1707 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        11 |        11 |        11 |        12 |        13 |       106 |     77500 |
|                  jbird                   |        10 |        11 |        12 |        12 |        12 |        13 |        32 |     75793 |
|                    Δ                     |         0 |         0 |         1 |         1 |         0 |         0 |       -74 |     -1707 |
|              Improvement %               |         0 |         0 |        -9 |        -9 |         0 |         0 |        70 |     -1707 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       119 |       109 |       106 |       104 |        99 |        92 |        10 |     77500 |
|                  jbird                   |       115 |       103 |       101 |        98 |        96 |        92 |        24 |     75793 |
|                    Δ                     |        -4 |        -6 |        -5 |        -6 |        -3 |         0 |        14 |     -1707 |
|              Improvement %               |        -3 |        -6 |        -5 |        -6 |        -3 |         0 |       140 |     -1707 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     77500 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |     75793 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     -1707 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     -1707 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77500 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75793 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1707 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77500 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75793 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1707 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     77500 |
|                  jbird                   |        74 |        74 |        74 |        74 |        74 |        74 |        74 |     75793 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     -1707 |
|              Improvement %               |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |     -1707 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     77500 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     75793 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     -1707 |
|              Improvement %               |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |     -1707 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       236 |       236 |       236 |       236 |       236 |       240 |       259 |     77500 |
|                  jbird                   |       224 |       225 |       225 |       226 |       226 |       227 |       255 |     75793 |
|                    Δ                     |       -12 |       -11 |       -11 |       -10 |       -10 |       -13 |        -4 |     -1707 |
|              Improvement %               |         5 |         5 |         5 |         4 |         4 |         5 |         2 |     -1707 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     77500 |
|                  jbird                   |        74 |        74 |        74 |        74 |        74 |        74 |        74 |     75793 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     -1707 |
|              Improvement %               |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |     -1707 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     32792 |     35135 |     35487 |     36319 |     42527 |     43679 |     70208 |     25151 |
|                  jbird                   |      8000 |      8671 |      8839 |      9007 |      9215 |      9631 |     34666 |     84083 |
|                    Δ                     |    -24792 |    -26464 |    -26648 |    -27312 |    -33312 |    -34048 |    -35542 |     58932 |
|              Improvement %               |        76 |        75 |        75 |        75 |        78 |        78 |        51 |     58932 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        37 |        37 |        38 |        44 |        46 |        68 |     25151 |
|                  jbird                   |         9 |        10 |        10 |        11 |        11 |        11 |        27 |     84083 |
|                    Δ                     |       -25 |       -27 |       -27 |       -27 |       -33 |       -35 |       -41 |     58932 |
|              Improvement %               |        74 |        73 |        73 |        71 |        75 |        76 |        60 |     58932 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        28 |        28 |        28 |        24 |        23 |        14 |     25151 |
|                  jbird                   |       125 |       115 |       113 |       111 |       109 |       104 |        29 |     84083 |
|                    Δ                     |        95 |        87 |        85 |        83 |        85 |        81 |        15 |     58932 |
|              Improvement %               |       317 |       311 |       304 |       296 |       354 |       352 |       107 |     58932 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     25151 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |     84083 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     58932 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     58932 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25151 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84083 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58932 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58932 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25151 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84083 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58932 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58932 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25151 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     84083 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     58932 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     58932 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     25151 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     84083 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     58932 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     58932 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1026 |      1026 |      1026 |      1026 |      1026 |      1032 |      1078 |     25151 |
|                  jbird                   |       217 |       217 |       217 |       217 |       217 |       217 |       246 |     84083 |
|                    Δ                     |      -809 |      -809 |      -809 |      -809 |      -809 |      -815 |      -832 |     58932 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        77 |     58932 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25151 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     84083 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     58932 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     58932 |

<p>
</details>

### Decode (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11176 |     11280 |     11346 |     11428 |     11518 |     12382 |     12382 |        88 |
|                  jbird                   |      9306 |      9462 |      9601 |      9781 |      9896 |     10035 |     10041 |       104 |
|                    Δ                     |     -1870 |     -1818 |     -1745 |     -1647 |     -1622 |     -2347 |     -2341 |        16 |
|              Improvement %               |        17 |        16 |        15 |        14 |        14 |        19 |        19 |        16 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11166 |     11272 |     11338 |     11411 |     11510 |     12365 |     12365 |        88 |
|                  jbird                   |      9300 |      9454 |      9601 |      9781 |      9888 |     10038 |     10038 |       104 |
|                    Δ                     |     -1866 |     -1818 |     -1737 |     -1630 |     -1622 |     -2327 |     -2327 |        16 |
|              Improvement %               |        17 |        16 |        15 |        14 |        14 |        19 |        19 |        16 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        89 |        89 |        88 |        88 |        87 |        81 |        81 |        88 |
|                  jbird                   |       107 |       106 |       104 |       102 |       101 |       100 |       100 |       104 |
|                    Δ                     |        18 |        17 |        16 |        14 |        14 |        19 |        19 |        16 |
|              Improvement %               |        20 |        19 |        18 |        16 |        16 |        23 |        23 |        16 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        88 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       104 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |        16 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        16 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        88 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        16 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        16 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        88 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        16 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        16 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        88 |
|                  jbird                   |        77 |        77 |        77 |        77 |        77 |        77 |        77 |       104 |
|                    Δ                     |        18 |        18 |        18 |        18 |        18 |        18 |        18 |        16 |
|              Improvement %               |       -31 |       -31 |       -31 |       -31 |       -31 |       -31 |       -31 |        16 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        88 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       104 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |        16 |
|              Improvement %               |      -150 |      -150 |      -150 |      -150 |      -150 |      -150 |      -150 |        16 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       309 |       309 |       309 |       309 |       309 |       317 |       317 |        88 |
|                  jbird                   |       239 |       239 |       240 |       240 |       241 |       242 |       242 |       104 |
|                    Δ                     |       -70 |       -70 |       -69 |       -69 |       -68 |       -75 |       -75 |        16 |
|              Improvement %               |        23 |        23 |        22 |        22 |        22 |        24 |        24 |        16 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        88 |
|                  jbird                   |        77 |        77 |        77 |        77 |        77 |        77 |        77 |       104 |
|                    Δ                     |        18 |        18 |        18 |        18 |        18 |        18 |        18 |        16 |
|              Improvement %               |       -31 |       -31 |       -31 |       -31 |       -31 |       -31 |       -31 |        16 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2837 |      2970 |      3019 |      3082 |      3129 |      3234 |      3288 |       330 |
|                  jbird                   |      1654 |      1751 |      1774 |      1793 |      1812 |      1844 |      1889 |       563 |
|                    Δ                     |     -1183 |     -1219 |     -1245 |     -1289 |     -1317 |     -1390 |     -1399 |       233 |
|              Improvement %               |        42 |        41 |        41 |        42 |        42 |        43 |        43 |       233 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2844 |      2966 |      3019 |      3078 |      3131 |      3238 |      3263 |       330 |
|                  jbird                   |      1656 |      1751 |      1775 |      1794 |      1812 |      1844 |      1883 |       563 |
|                    Δ                     |     -1188 |     -1215 |     -1244 |     -1284 |     -1319 |     -1394 |     -1380 |       233 |
|              Improvement %               |        42 |        41 |        41 |        42 |        42 |        43 |        42 |       233 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       352 |       337 |       331 |       325 |       319 |       309 |       304 |       330 |
|                  jbird                   |       605 |       571 |       564 |       558 |       552 |       542 |       529 |       563 |
|                    Δ                     |       253 |       234 |       233 |       233 |       233 |       233 |       225 |       233 |
|              Improvement %               |        72 |        69 |        70 |        72 |        73 |        75 |        74 |       233 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       330 |
|                  jbird                   |        27 |        28 |        28 |        28 |        28 |        28 |        28 |       563 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       233 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       233 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       233 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       233 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       233 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       233 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       330 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       563 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       233 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       233 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       330 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       563 |
|                    Δ                     |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |       233 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       233 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        77 |        77 |        77 |        77 |        77 |        78 |        78 |       330 |
|                  jbird                   |        43 |        44 |        44 |        44 |        44 |        44 |        44 |       563 |
|                    Δ                     |       -34 |       -33 |       -33 |       -33 |       -33 |       -34 |       -34 |       233 |
|              Improvement %               |        44 |        43 |        43 |        43 |        43 |        44 |        44 |       233 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       330 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       563 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       233 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       233 |

<p>
</details>

### Decode (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       597 |       636 |       647 |       663 |       710 |       731 |       763 |      1524 |
|                  jbird                   |       152 |       163 |       165 |       167 |       175 |       190 |       277 |      5887 |
|                    Δ                     |      -445 |      -473 |      -482 |      -496 |      -535 |      -541 |      -486 |      4363 |
|              Improvement %               |        75 |        74 |        74 |        75 |        75 |        74 |        64 |      4363 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       598 |       637 |       649 |       664 |       711 |       731 |       765 |      1524 |
|                  jbird                   |       153 |       164 |       167 |       169 |       177 |       191 |       271 |      5887 |
|                    Δ                     |      -445 |      -473 |      -482 |      -495 |      -534 |      -540 |      -494 |      4363 |
|              Improvement %               |        74 |        74 |        74 |        75 |        75 |        74 |        65 |      4363 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1676 |      1573 |      1546 |      1509 |      1410 |      1369 |      1311 |      1524 |
|                  jbird                   |      6592 |      6151 |      6051 |      5975 |      5731 |      5259 |      3606 |      5887 |
|                    Δ                     |      4916 |      4578 |      4505 |      4466 |      4321 |      3890 |      2295 |      4363 |
|              Improvement %               |       293 |       291 |       291 |       296 |       306 |       284 |       175 |      4363 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1524 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      5887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4363 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1524 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4363 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1524 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4363 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      1524 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      5887 |
|                    Δ                     |     -3852 |     -3852 |     -3852 |     -3852 |     -3852 |     -3852 |     -3852 |      4363 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      4363 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       629 |       629 |       629 |       629 |       629 |       629 |       629 |      1524 |
|                  jbird                   |       292 |       292 |       292 |       292 |       292 |       292 |       292 |      5887 |
|                    Δ                     |      -337 |      -337 |      -337 |      -337 |      -337 |      -337 |      -337 |      4363 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        54 |      4363 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     15717 |     15720 |     15720 |     15720 |     15737 |     15786 |     15813 |      1524 |
|                  jbird                   |      3762 |      3764 |      3764 |      3764 |      3764 |      3781 |      3791 |      5887 |
|                    Δ                     |    -11955 |    -11956 |    -11956 |    -11956 |    -11973 |    -12005 |    -12022 |      4363 |
|              Improvement %               |        76 |        76 |        76 |        76 |        76 |        76 |        76 |      4363 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      1524 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      5887 |
|                    Δ                     |     -3852 |     -3852 |     -3852 |     -3852 |     -3852 |     -3852 |     -3852 |      4363 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      4363 |

<p>
</details>

