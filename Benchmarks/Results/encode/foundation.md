
## Comparing results between 'foundation' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.2.0: Wed Oct 28 21:51:24 PDT 2026; root:xnu-13432.41.4~62/RELEASE_ARM64_T6050
```
## EncodeBenchmarks

### Encode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3507 |      3703 |      4121 |      4755 |      5083 |      5304 |      5723 |       234 |
|                  jbird                   |      2010 |      2081 |      2109 |      2152 |      2249 |      3420 |      4542 |       463 |
|                    Δ                     |     -1497 |     -1622 |     -2012 |     -2603 |     -2834 |     -1884 |     -1181 |       229 |
|              Improvement %               |        43 |        44 |        49 |        55 |        56 |        36 |        21 |       229 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3509 |      3707 |      4114 |      4764 |      5087 |      5308 |      5728 |       234 |
|                  jbird                   |      2012 |      2082 |      2109 |      2152 |      2249 |      3424 |      4548 |       463 |
|                    Δ                     |     -1497 |     -1625 |     -2005 |     -2612 |     -2838 |     -1884 |     -1180 |       229 |
|              Improvement %               |        43 |        44 |        49 |        55 |        56 |        35 |        21 |       229 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       285 |       270 |       242 |       210 |       197 |       189 |       175 |       234 |
|                  jbird                   |       497 |       481 |       474 |       465 |       445 |       292 |       220 |       463 |
|                    Δ                     |       212 |       211 |       232 |       255 |       248 |       103 |        45 |       229 |
|              Improvement %               |        74 |        78 |        96 |       121 |       126 |        54 |        26 |       229 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        21 |        21 |        21 |        21 |        21 |        21 |       234 |
|                  jbird                   |        19 |        21 |        21 |        21 |        21 |        21 |        21 |       463 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       234 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       234 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       234 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       463 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       229 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       229 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |       234 |
|                  jbird                   |      5165 |      5165 |      6213 |      6213 |      6213 |      6213 |      6213 |       463 |
|                    Δ                     |     -1964 |     -1964 |      -916 |      -916 |      -916 |      -916 |      -916 |       229 |
|              Improvement %               |        28 |        28 |        13 |        13 |        13 |        13 |        13 |       229 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        90 |        91 |        91 |        91 |        91 |        92 |        93 |       234 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        58 |       463 |
|                    Δ                     |       -34 |       -35 |       -35 |       -35 |       -35 |       -36 |       -35 |       229 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        39 |        38 |       229 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       234 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       463 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       229 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       229 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       920 |       979 |       999 |      1022 |      1042 |      1098 |      1217 |       994 |
|                  jbird                   |       501 |       517 |       555 |       719 |       764 |       822 |       849 |      1590 |
|                    Δ                     |      -419 |      -462 |      -444 |      -303 |      -278 |      -276 |      -368 |       596 |
|              Improvement %               |        46 |        47 |        44 |        30 |        27 |        25 |        30 |       596 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       921 |       980 |      1000 |      1023 |      1044 |      1100 |      1219 |       994 |
|                  jbird                   |       503 |       518 |       556 |       721 |       766 |       824 |       849 |      1590 |
|                    Δ                     |      -418 |      -462 |      -444 |      -302 |      -278 |      -276 |      -370 |       596 |
|              Improvement %               |        45 |        47 |        44 |        30 |        27 |        25 |        30 |       596 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1087 |      1022 |      1001 |       978 |       960 |       911 |       821 |       994 |
|                  jbird                   |      1995 |      1936 |      1802 |      1392 |      1308 |      1217 |      1178 |      1590 |
|                    Δ                     |       908 |       914 |       801 |       414 |       348 |       306 |       357 |       596 |
|              Improvement %               |        84 |        89 |        80 |        42 |        36 |        34 |        43 |       596 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |       994 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1590 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       596 |
|              Improvement %               |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       596 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1590 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       596 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1590 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       596 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |       994 |
|                  jbird                   |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      1590 |
|                    Δ                     |      -783 |      -783 |      -783 |      -783 |      -783 |      -783 |      -783 |       596 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       596 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1761 |      1761 |      1761 |      1761 |      1761 |      1761 |      1761 |       994 |
|                  jbird                   |      1549 |      1549 |      1549 |      1549 |      1549 |      1549 |      1549 |      1590 |
|                    Δ                     |      -212 |      -212 |      -212 |      -212 |      -212 |      -212 |      -212 |       596 |
|              Improvement %               |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       596 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        24 |       994 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1590 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       596 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        38 |       596 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |       994 |
|                  jbird                   |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      1590 |
|                    Δ                     |      -783 |      -783 |      -783 |      -783 |      -783 |      -783 |      -783 |       596 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       596 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1910 |      2049 |      2128 |      2357 |      2533 |      2783 |      2830 |       451 |
|                  jbird                   |      1012 |      1038 |      1051 |      1067 |      1080 |      1130 |      6254 |       940 |
|                    Δ                     |      -898 |     -1011 |     -1077 |     -1290 |     -1453 |     -1653 |      3424 |       489 |
|              Improvement %               |        47 |        49 |        51 |        55 |        57 |        59 |      -121 |       489 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1912 |      2051 |      2130 |      2357 |      2533 |      2785 |      2838 |       451 |
|                  jbird                   |      1014 |      1040 |      1053 |      1068 |      1079 |      1133 |      1390 |       940 |
|                    Δ                     |      -898 |     -1011 |     -1077 |     -1289 |     -1454 |     -1652 |     -1448 |       489 |
|              Improvement %               |        47 |        49 |        51 |        55 |        57 |        59 |        51 |       489 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       524 |       488 |       470 |       424 |       395 |       359 |       353 |       451 |
|                  jbird                   |       988 |       964 |       952 |       938 |       926 |       885 |       160 |       940 |
|                    Δ                     |       464 |       476 |       482 |       514 |       531 |       526 |      -193 |       489 |
|              Improvement %               |        89 |        98 |       103 |       121 |       134 |       147 |       -55 |       489 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        17 |        17 |        17 |        17 |        17 |        17 |       451 |
|                  jbird                   |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       940 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       489 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       489 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       489 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       489 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       489 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       489 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7950 |      7950 |      7950 |      7950 |      7950 |      7950 |      7950 |       451 |
|                  jbird                   |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       940 |
|                    Δ                     |     -1576 |     -1576 |     -1576 |     -1576 |     -1576 |     -1576 |     -1576 |       489 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       489 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3556 |      3556 |      3556 |      3556 |      3556 |      3556 |      3556 |       451 |
|                  jbird                   |      3098 |      3098 |      3098 |      3098 |      3098 |      3098 |      3098 |       940 |
|                    Δ                     |      -458 |      -458 |      -458 |      -458 |      -458 |      -458 |      -458 |       489 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       489 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        47 |        47 |       451 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        30 |       940 |
|                    Δ                     |       -17 |       -17 |       -17 |       -17 |       -17 |       -19 |       -17 |       489 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        40 |        36 |       489 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7950 |      7950 |      7950 |      7950 |      7950 |      7950 |      7950 |       451 |
|                  jbird                   |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       940 |
|                    Δ                     |     -1576 |     -1576 |     -1576 |     -1576 |     -1576 |     -1576 |     -1576 |       489 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       489 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        19 |        20 |        21 |        21 |        22 |        22 |        50 |
|                  jbird                   |        10 |        10 |        10 |        11 |        11 |        11 |        11 |        95 |
|                    Δ                     |        -9 |        -9 |       -10 |       -10 |       -10 |       -11 |       -11 |        45 |
|              Improvement %               |        47 |        47 |        50 |        48 |        48 |        50 |        50 |        45 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        19 |        20 |        21 |        21 |        22 |        22 |        50 |
|                  jbird                   |        10 |        10 |        10 |        11 |        11 |        11 |        11 |        95 |
|                    Δ                     |        -9 |        -9 |       -10 |       -10 |       -10 |       -11 |       -11 |        45 |
|              Improvement %               |        47 |        47 |        50 |        48 |        48 |        50 |        50 |        45 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        50 |        48 |        48 |        46 |        46 |        50 |
|                  jbird                   |        97 |        96 |        96 |        94 |        92 |        89 |        89 |        95 |
|                    Δ                     |        45 |        44 |        46 |        46 |        44 |        43 |        43 |        45 |
|              Improvement %               |        87 |        85 |        92 |        96 |        92 |        93 |        93 |        45 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        50 |
|                  jbird                   |        45 |        48 |        48 |        48 |        48 |        48 |        48 |        95 |
|                    Δ                     |         0 |         3 |         3 |         3 |         3 |         3 |         3 |        45 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        45 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        50 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        95 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        45 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        45 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        50 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        95 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        45 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        45 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        50 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        95 |
|                    Δ                     |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        45 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |        45 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        35 |        35 |        35 |        35 |        50 |
|                  jbird                   |        30 |        30 |        30 |        32 |        32 |        32 |        32 |        95 |
|                    Δ                     |        -5 |        -5 |        -5 |        -3 |        -3 |        -3 |        -3 |        45 |
|              Improvement %               |        14 |        14 |        14 |         9 |         9 |         9 |         9 |        45 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       451 |       451 |       451 |       451 |       452 |       453 |       453 |        50 |
|                  jbird                   |       279 |       279 |       279 |       279 |       279 |       283 |       283 |        95 |
|                    Δ                     |      -172 |      -172 |      -172 |      -172 |      -173 |      -170 |      -170 |        45 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |        45 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        50 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        95 |
|                    Δ                     |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        45 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |        45 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       228 |       236 |       254 |       262 |       279 |       297 |       451 |      3893 |
|                  jbird                   |       126 |       129 |       131 |       134 |       137 |       158 |       211 |      7351 |
|                    Δ                     |      -102 |      -107 |      -123 |      -128 |      -142 |      -139 |      -240 |      3458 |
|              Improvement %               |        45 |        45 |        48 |        49 |        51 |        47 |        53 |      3458 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       229 |       237 |       255 |       264 |       281 |       298 |       453 |      3893 |
|                  jbird                   |       128 |       131 |       133 |       136 |       139 |       154 |       212 |      7351 |
|                    Δ                     |      -101 |      -106 |      -122 |      -128 |      -142 |      -144 |      -241 |      3458 |
|              Improvement %               |        44 |        45 |        48 |        48 |        51 |        48 |        53 |      3458 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4391 |      4247 |      3945 |      3817 |      3585 |      3367 |      2215 |      3893 |
|                  jbird                   |      7916 |      7739 |      7639 |      7455 |      7279 |      6343 |      4747 |      7351 |
|                    Δ                     |      3525 |      3492 |      3694 |      3638 |      3694 |      2976 |      2532 |      3458 |
|              Improvement %               |        80 |        82 |        94 |        95 |       103 |        88 |       114 |      3458 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      3893 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      7351 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      3458 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |      3458 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3893 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7351 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3458 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3458 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3893 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7351 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3458 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3458 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1007 |      1007 |      1007 |      1007 |      1007 |      1007 |      1007 |      3893 |
|                  jbird                   |       820 |       820 |       820 |       820 |       820 |       820 |       820 |      7351 |
|                    Δ                     |      -187 |      -187 |      -187 |      -187 |      -187 |      -187 |      -187 |      3458 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      3458 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       377 |       377 |       377 |       377 |       377 |       377 |       377 |      3893 |
|                  jbird                   |       386 |       386 |       386 |       386 |       386 |       386 |       386 |      7351 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      3458 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      3458 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5649 |      5652 |      5652 |      5652 |      5657 |      5808 |      5843 |      3893 |
|                  jbird                   |      3520 |      3523 |      3523 |      3523 |      3523 |      3641 |      3730 |      7351 |
|                    Δ                     |     -2129 |     -2129 |     -2129 |     -2129 |     -2134 |     -2167 |     -2113 |      3458 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        37 |        36 |      3458 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1007 |      1007 |      1007 |      1007 |      1007 |      1007 |      1007 |      3893 |
|                  jbird                   |       820 |       820 |       820 |       820 |       820 |       820 |       820 |      7351 |
|                    Δ                     |      -187 |      -187 |      -187 |      -187 |      -187 |      -187 |      -187 |      3458 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      3458 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       146 |       158 |       168 |       191 |       195 |       214 |       233 |      5668 |
|                  jbird                   |        94 |       100 |       105 |       107 |       112 |       129 |       280 |      9224 |
|                    Δ                     |       -52 |       -58 |       -63 |       -84 |       -83 |       -85 |        47 |      3556 |
|              Improvement %               |        36 |        37 |        38 |        44 |        43 |        40 |       -20 |      3556 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       148 |       160 |       170 |       192 |       197 |       214 |       235 |      5668 |
|                  jbird                   |        96 |       102 |       106 |       109 |       114 |       128 |       279 |      9224 |
|                    Δ                     |       -52 |       -58 |       -64 |       -83 |       -83 |       -86 |        44 |      3556 |
|              Improvement %               |        35 |        36 |        38 |        43 |        42 |        40 |       -19 |      3556 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6840 |      6327 |      5947 |      5251 |      5131 |      4679 |      4289 |      5668 |
|                  jbird                   |     10638 |      9959 |      9543 |      9335 |      8927 |      7783 |      3568 |      9224 |
|                    Δ                     |      3798 |      3632 |      3596 |      4084 |      3796 |      3104 |      -721 |      3556 |
|              Improvement %               |        56 |        57 |        60 |        78 |        74 |        66 |       -17 |      3556 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5668 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        15 |        15 |      9224 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         1 |         1 |      3556 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |        -7 |        -7 |      3556 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5668 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9224 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3556 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3556 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5668 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9224 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3556 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3556 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      5668 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9224 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      3556 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |      3556 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       196 |       196 |       196 |       196 |       196 |       196 |       196 |      5668 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      9224 |
|                    Δ                     |       191 |       191 |       191 |       191 |       191 |       191 |       191 |      3556 |
|              Improvement %               |       -97 |       -97 |       -97 |       -97 |       -97 |       -97 |       -97 |      3556 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5068 |      5071 |      5071 |      5071 |      5075 |      5087 |      5102 |      5668 |
|                  jbird                   |      2650 |      2652 |      2652 |      2652 |      2654 |      2669 |      2778 |      9224 |
|                    Δ                     |     -2418 |     -2419 |     -2419 |     -2419 |     -2421 |     -2418 |     -2324 |      3556 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        46 |      3556 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      5668 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9224 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      3556 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |      3556 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17856 |     18465 |     18891 |     19202 |     20234 |     23905 |     23905 |        53 |
|                  jbird                   |      7320 |      7463 |      7508 |      7582 |      7746 |      8307 |      8472 |       133 |
|                    Δ                     |    -10536 |    -11002 |    -11383 |    -11620 |    -12488 |    -15598 |    -15433 |        80 |
|              Improvement %               |        59 |        60 |        60 |        61 |        62 |        65 |        65 |        80 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17844 |     18448 |     18891 |     19202 |     20218 |     23900 |     23900 |        53 |
|                  jbird                   |      7325 |      7455 |      7512 |      7578 |      7741 |      8188 |      8365 |       133 |
|                    Δ                     |    -10519 |    -10993 |    -11379 |    -11624 |    -12477 |    -15712 |    -15535 |        80 |
|              Improvement %               |        59 |        60 |        60 |        61 |        62 |        66 |        65 |        80 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        54 |        53 |        52 |        49 |        42 |        42 |        53 |
|                  jbird                   |       137 |       134 |       133 |       132 |       129 |       120 |       118 |       133 |
|                    Δ                     |        81 |        80 |        80 |        80 |        80 |        78 |        76 |        80 |
|              Improvement %               |       145 |       148 |       151 |       154 |       163 |       186 |       181 |        80 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        38 |        38 |        38 |        38 |        38 |        38 |        53 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       133 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |        80 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |        80 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        53 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        80 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        80 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        53 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        80 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        80 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       257 |       257 |       257 |       257 |       257 |       257 |       257 |        53 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       133 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -197 |      -197 |      -197 |        80 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        77 |        80 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        53 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       133 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        80 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |        80 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       556 |       556 |       556 |       556 |       556 |       565 |       565 |        53 |
|                  jbird                   |       226 |       226 |       226 |       226 |       226 |       226 |       227 |       133 |
|                    Δ                     |      -330 |      -330 |      -330 |      -330 |      -330 |      -339 |      -338 |        80 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        60 |        80 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       257 |       257 |       257 |       257 |       257 |       257 |       257 |        53 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       133 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -197 |      -197 |      -197 |        80 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        77 |        80 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       178 |       182 |       190 |       208 |       230 |       306 |      5272 |
|                  jbird                   |        80 |        84 |        86 |        90 |        96 |       110 |       201 |     10886 |
|                    Δ                     |       -87 |       -94 |       -96 |      -100 |      -112 |      -120 |      -105 |      5614 |
|              Improvement %               |        52 |        53 |        53 |        53 |        54 |        52 |        34 |      5614 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       169 |       179 |       184 |       191 |       209 |       231 |       307 |      5272 |
|                  jbird                   |        82 |        86 |        88 |        92 |        98 |       110 |       191 |     10886 |
|                    Δ                     |       -87 |       -93 |       -96 |       -99 |      -111 |      -121 |      -116 |      5614 |
|              Improvement %               |        51 |        52 |        52 |        52 |        53 |        52 |        38 |      5614 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5985 |      5627 |      5487 |      5271 |      4807 |      4351 |      3271 |      5272 |
|                  jbird                   |     12474 |     11847 |     11591 |     11087 |     10463 |      9063 |      4973 |     10886 |
|                    Δ                     |      6489 |      6220 |      6104 |      5816 |      5656 |      4712 |      1702 |      5614 |
|              Improvement %               |       108 |       111 |       111 |       110 |       118 |       108 |        52 |      5614 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5272 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     10886 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5614 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5614 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5272 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10886 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5614 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5614 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5272 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10886 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5614 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5614 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      5272 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10886 |
|                    Δ                     |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |      5614 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      5614 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       426 |       426 |       426 |       426 |       426 |       426 |       426 |      5272 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10886 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |      5614 |
|              Improvement %               |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5614 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4735 |      4735 |      4735 |      4735 |      4739 |      4755 |      5039 |      5272 |
|                  jbird                   |      2002 |      2002 |      2002 |      2002 |      2002 |      2020 |      2158 |     10886 |
|                    Δ                     |     -2733 |     -2733 |     -2733 |     -2733 |     -2737 |     -2735 |     -2881 |      5614 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        57 |      5614 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      5272 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10886 |
|                    Δ                     |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |      5614 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      5614 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       205 |       218 |       221 |       226 |       235 |       257 |       424 |      4405 |
|                  jbird                   |        97 |       102 |       108 |       113 |       120 |       144 |      1182 |      8852 |
|                    Δ                     |      -108 |      -116 |      -113 |      -113 |      -115 |      -113 |       758 |      4447 |
|              Improvement %               |        53 |        53 |        51 |        50 |        49 |        44 |      -179 |      4447 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       207 |       220 |       222 |       228 |       237 |       256 |       425 |      4405 |
|                  jbird                   |        99 |       103 |       109 |       114 |       122 |       140 |       475 |      8852 |
|                    Δ                     |      -108 |      -117 |      -113 |      -114 |      -115 |      -116 |        50 |      4447 |
|              Improvement %               |        52 |        53 |        51 |        50 |        49 |        45 |       -12 |      4447 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4872 |      4595 |      4531 |      4419 |      4255 |      3899 |      2361 |      4405 |
|                  jbird                   |     10296 |      9831 |      9295 |      8887 |      8343 |      6967 |       846 |      8852 |
|                    Δ                     |      5424 |      5236 |      4764 |      4468 |      4088 |      3068 |     -1515 |      4447 |
|              Improvement %               |       111 |       114 |       105 |       101 |        96 |        79 |       -64 |      4447 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      4405 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      8852 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4447 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4447 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4405 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8852 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4447 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4447 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4405 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8852 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4447 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4447 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      4405 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8852 |
|                    Δ                     |     -2141 |     -2141 |     -2141 |     -2141 |     -2141 |     -2141 |     -2141 |      4447 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4447 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       332 |       332 |       332 |       332 |       332 |       332 |       332 |      4405 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      8852 |
|                    Δ                     |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |      4447 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      4447 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5559 |      5562 |      5562 |      5562 |      5566 |      5583 |      5954 |      4405 |
|                  jbird                   |      2403 |      2404 |      2404 |      2404 |      2406 |      2425 |      2760 |      8852 |
|                    Δ                     |     -3156 |     -3158 |     -3158 |     -3158 |     -3160 |     -3158 |     -3194 |      4447 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        54 |      4447 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      4405 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8852 |
|                    Δ                     |     -2141 |     -2141 |     -2141 |     -2141 |     -2141 |     -2141 |     -2141 |      4447 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4447 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     66917 |     75135 |     84799 |     87167 |     98559 |    110335 |    146916 |     11568 |
|                  jbird                   |      6916 |      7211 |      7295 |      7503 |      7875 |     10671 |    151709 |     91092 |
|                    Δ                     |    -60001 |    -67924 |    -77504 |    -79664 |    -90684 |    -99664 |      4793 |     79524 |
|              Improvement %               |        90 |        90 |        91 |        91 |        92 |        90 |        -3 |     79524 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     68582 |     76799 |     86719 |     88895 |    100223 |    111551 |    148667 |     11568 |
|                  jbird                   |      8542 |      8919 |      9047 |      9255 |      9791 |     13711 |    119542 |     91092 |
|                    Δ                     |    -60040 |    -67880 |    -77672 |    -79640 |    -90432 |    -97840 |    -29125 |     79524 |
|              Improvement %               |        88 |        88 |        90 |        90 |        90 |        88 |        20 |     79524 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        13 |        12 |        11 |        10 |         9 |         7 |     11568 |
|                  jbird                   |       145 |       139 |       137 |       133 |       127 |        94 |         7 |     91092 |
|                    Δ                     |       130 |       126 |       125 |       122 |       117 |        85 |         0 |     79524 |
|              Improvement %               |       867 |       969 |      1042 |      1109 |      1170 |       944 |         0 |     79524 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     11568 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     91092 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79524 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79524 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11568 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     91092 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79524 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79524 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11568 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     91092 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79524 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79524 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     11568 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     91092 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     79524 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     79524 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       288 |       288 |       288 |       288 |       288 |       288 |       288 |     11568 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     91092 |
|                    Δ                     |       -53 |       -53 |       -53 |       -53 |       -53 |       -53 |       -53 |     79524 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |     79524 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1042 |      1042 |      1042 |      1042 |      1042 |      1059 |      1121 |     11568 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       167 |       266 |     91092 |
|                    Δ                     |      -878 |      -878 |      -878 |      -878 |      -878 |      -892 |      -855 |     79524 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        84 |        76 |     79524 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     11568 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     91092 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     79524 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     79524 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2461 |      2550 |      2613 |      2689 |      2761 |      2972 |      4800 |       379 |
|                  jbird                   |      1549 |      1593 |      1613 |      1636 |      1689 |      1867 |      2114 |       613 |
|                    Δ                     |      -912 |      -957 |     -1000 |     -1053 |     -1072 |     -1105 |     -2686 |       234 |
|              Improvement %               |        37 |        38 |        38 |        39 |        39 |        37 |        56 |       234 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2463 |      2550 |      2613 |      2685 |      2763 |      2906 |      4470 |       379 |
|                  jbird                   |      1551 |      1595 |      1615 |      1637 |      1688 |      1865 |      2099 |       613 |
|                    Δ                     |      -912 |      -955 |      -998 |     -1048 |     -1075 |     -1041 |     -2371 |       234 |
|              Improvement %               |        37 |        37 |        38 |        39 |        39 |        36 |        53 |       234 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       406 |       392 |       383 |       372 |       362 |       337 |       208 |       379 |
|                  jbird                   |       645 |       628 |       620 |       611 |       592 |       536 |       473 |       613 |
|                    Δ                     |       239 |       236 |       237 |       239 |       230 |       199 |       265 |       234 |
|              Improvement %               |        59 |        60 |        62 |        64 |        64 |        59 |       127 |       234 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        18 |        18 |        18 |       379 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       613 |
|                    Δ                     |         0 |         1 |         1 |         1 |         0 |         0 |         0 |       234 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |         0 |         0 |         0 |       234 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       234 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       234 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       234 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       234 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |       379 |
|                  jbird                   |      7943 |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |       613 |
|                    Δ                     |      -218 |      -218 |      -217 |      -217 |      -217 |      -217 |      -217 |       234 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       234 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5066 |      5066 |      5066 |      5066 |      5066 |      5066 |      5066 |       379 |
|                  jbird                   |      3568 |      3570 |      3585 |      3585 |      3585 |      3585 |      3585 |       613 |
|                    Δ                     |     -1498 |     -1496 |     -1481 |     -1481 |     -1481 |     -1481 |     -1481 |       234 |
|              Improvement %               |        30 |        30 |        29 |        29 |        29 |        29 |        29 |       234 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        58 |        58 |        58 |        58 |        59 |        60 |       379 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        39 |        40 |       613 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       234 |
|              Improvement %               |        34 |        34 |        34 |        34 |        34 |        34 |        33 |       234 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |       379 |
|                  jbird                   |      7943 |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |       613 |
|                    Δ                     |      -218 |      -218 |      -217 |      -217 |      -217 |      -217 |      -217 |       234 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       234 |

<p>
</details>

