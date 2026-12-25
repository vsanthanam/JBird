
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
|                foundation                |      3498 |      3586 |      3633 |      3705 |      3762 |      4436 |      4777 |       273 |
|                  jbird                   |      1478 |      1506 |      1519 |      1536 |      1554 |      1993 |      7520 |       643 |
|                    Δ                     |     -2020 |     -2080 |     -2114 |     -2169 |     -2208 |     -2443 |      2743 |       370 |
|              Improvement %               |        58 |        58 |        58 |        59 |        59 |        55 |       -57 |       370 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3500 |      3586 |      3631 |      3709 |      3760 |      4440 |      4781 |       273 |
|                  jbird                   |      1479 |      1508 |      1520 |      1535 |      1553 |      1956 |      2234 |       643 |
|                    Δ                     |     -2021 |     -2078 |     -2111 |     -2174 |     -2207 |     -2484 |     -2547 |       370 |
|              Improvement %               |        58 |        58 |        58 |        59 |        59 |        56 |        53 |       370 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       286 |       279 |       275 |       270 |       266 |       226 |       209 |       273 |
|                  jbird                   |       677 |       664 |       659 |       651 |       644 |       502 |       133 |       643 |
|                    Δ                     |       391 |       385 |       384 |       381 |       378 |       276 |       -76 |       370 |
|              Improvement %               |       137 |       138 |       140 |       141 |       142 |       122 |       -36 |       370 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        27 |        27 |        27 |        27 |        27 |        27 |       273 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       643 |
|                    Δ                     |        -1 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       370 |
|              Improvement %               |         4 |         7 |         7 |         7 |         7 |         7 |         7 |       370 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       273 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       370 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       370 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       273 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       370 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       370 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       273 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       643 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       370 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       370 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       273 |
|                  jbird                   |      1842 |      1842 |      1842 |      1842 |      1842 |      1842 |      1842 |       643 |
|                    Δ                     |     -2750 |     -2750 |     -2750 |     -2750 |     -2750 |     -2750 |     -2750 |       370 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       370 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       105 |       105 |       105 |       105 |       105 |       107 |       107 |       273 |
|                  jbird                   |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       643 |
|                    Δ                     |       -61 |       -61 |       -61 |       -61 |       -61 |       -62 |       -62 |       370 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |       370 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       273 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       643 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       370 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       370 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       886 |       919 |       932 |       959 |      1015 |      1073 |      1114 |      1054 |
|                  jbird                   |       413 |       434 |       441 |       453 |       480 |       499 |      6579 |      2207 |
|                    Δ                     |      -473 |      -485 |      -491 |      -506 |      -535 |      -574 |      5465 |      1153 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |      -491 |      1153 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       888 |       921 |       934 |       961 |      1016 |      1075 |      1116 |      1054 |
|                  jbird                   |       414 |       436 |       442 |       455 |       481 |       501 |       563 |      2207 |
|                    Δ                     |      -474 |      -485 |      -492 |      -506 |      -535 |      -574 |      -553 |      1153 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        50 |      1153 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1129 |      1088 |      1073 |      1043 |       985 |       932 |       898 |      1054 |
|                  jbird                   |      2423 |      2303 |      2271 |      2209 |      2085 |      2005 |       152 |      2207 |
|                    Δ                     |      1294 |      1215 |      1198 |      1166 |      1100 |      1073 |      -746 |      1153 |
|              Improvement %               |       115 |       112 |       112 |       112 |       112 |       115 |       -83 |      1153 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      1054 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      2207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1153 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1153 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1153 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1054 |
|                  jbird                   |      3857 |      3857 |      3857 |      3857 |      3857 |      3857 |      3857 |      2207 |
|                    Δ                     |     -1178 |     -1178 |     -1178 |     -1178 |     -1178 |     -1178 |     -1178 |      1153 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1153 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1054 |
|                  jbird                   |       650 |       650 |       650 |       650 |       650 |       650 |       650 |      2207 |
|                    Δ                     |      -633 |      -633 |      -633 |      -633 |      -633 |      -633 |      -633 |      1153 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |      1153 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1054 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        13 |      2207 |
|                    Δ                     |       -14 |       -14 |       -14 |       -14 |       -14 |       -15 |       -14 |      1153 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        56 |        52 |      1153 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1054 |
|                  jbird                   |      3857 |      3857 |      3857 |      3857 |      3857 |      3857 |      3857 |      2207 |
|                    Δ                     |     -1178 |     -1178 |     -1178 |     -1178 |     -1178 |     -1178 |     -1178 |      1153 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1153 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1760 |      1814 |      1849 |      1906 |      1930 |      2041 |      2144 |       536 |
|                  jbird                   |       767 |       785 |       793 |       802 |       825 |       857 |      6486 |      1241 |
|                    Δ                     |      -993 |     -1029 |     -1056 |     -1104 |     -1105 |     -1184 |      4342 |       705 |
|              Improvement %               |        56 |        57 |        57 |        58 |        57 |        58 |      -203 |       705 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1762 |      1815 |      1849 |      1907 |      1932 |      2042 |      2146 |       536 |
|                  jbird                   |       769 |       787 |       795 |       804 |       826 |       856 |       945 |      1241 |
|                    Δ                     |      -993 |     -1028 |     -1054 |     -1103 |     -1106 |     -1186 |     -1201 |       705 |
|              Improvement %               |        56 |        57 |        57 |        58 |        57 |        58 |        56 |       705 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       568 |       552 |       541 |       525 |       518 |       490 |       467 |       536 |
|                  jbird                   |      1304 |      1274 |      1261 |      1247 |      1212 |      1168 |       154 |      1241 |
|                    Δ                     |       736 |       722 |       720 |       722 |       694 |       678 |      -313 |       705 |
|              Improvement %               |       130 |       131 |       133 |       138 |       134 |       138 |       -67 |       705 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       536 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      1241 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       536 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1241 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       536 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1241 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |       536 |
|                  jbird                   |      7035 |      7035 |      7035 |      7035 |      7035 |      7035 |      7035 |      1241 |
|                    Δ                     |     -3005 |     -3005 |     -3005 |     -3005 |     -3005 |     -3005 |     -3005 |       705 |
|              Improvement %               |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       705 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       536 |
|                  jbird                   |      1113 |      1113 |      1113 |      1113 |      1113 |      1113 |      1113 |      1241 |
|                    Δ                     |     -1273 |     -1273 |     -1273 |     -1273 |     -1273 |     -1273 |     -1273 |       705 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       705 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        52 |        52 |        52 |        53 |        54 |       536 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1241 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -30 |       -31 |       705 |
|              Improvement %               |        56 |        56 |        56 |        56 |        56 |        57 |        57 |       705 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |       536 |
|                  jbird                   |      7035 |      7035 |      7035 |      7035 |      7035 |      7035 |      7035 |      1241 |
|                    Δ                     |     -3005 |     -3005 |     -3005 |     -3005 |     -3005 |     -3005 |     -3005 |       705 |
|              Improvement %               |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       705 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     18262 |     18612 |     18792 |     18907 |     18989 |     19176 |     19176 |        54 |
|                  jbird                   |      7118 |      7348 |      7578 |      7733 |      7778 |      8057 |      8492 |       133 |
|                    Δ                     |    -11144 |    -11264 |    -11214 |    -11174 |    -11211 |    -11119 |    -10684 |        79 |
|              Improvement %               |        61 |        61 |        60 |        59 |        59 |        58 |        56 |        79 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     18252 |     18596 |     18776 |     18907 |     18989 |     19174 |     19174 |        54 |
|                  jbird                   |      7120 |      7344 |      7569 |      7733 |      7774 |      8049 |      8489 |       133 |
|                    Δ                     |    -11132 |    -11252 |    -11207 |    -11174 |    -11215 |    -11125 |    -10685 |        79 |
|              Improvement %               |        61 |        61 |        60 |        59 |        59 |        58 |        56 |        79 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        55 |        54 |        53 |        53 |        53 |        52 |        52 |        54 |
|                  jbird                   |       140 |       136 |       132 |       129 |       129 |       124 |       118 |       133 |
|                    Δ                     |        85 |        82 |        79 |        76 |        76 |        72 |        66 |        79 |
|              Improvement %               |       155 |       152 |       149 |       143 |       143 |       138 |       127 |        79 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        37 |        37 |        37 |        37 |        37 |        37 |        54 |
|                  jbird                   |        25 |        29 |        29 |        29 |        29 |        29 |        29 |       133 |
|                    Δ                     |       -11 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        79 |
|              Improvement %               |        31 |        22 |        22 |        22 |        22 |        22 |        22 |        79 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        79 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        79 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        79 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        79 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        54 |
|                  jbird                   |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       133 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |        79 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |        79 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     21457 |     21457 |     21457 |     21457 |     21457 |     21457 |     21457 |        54 |
|                  jbird                   |      7229 |      7229 |      7229 |      7229 |      7229 |      7229 |      7229 |       133 |
|                    Δ                     |    -14228 |    -14228 |    -14228 |    -14228 |    -14228 |    -14228 |    -14228 |        79 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        79 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       524 |       525 |       525 |       525 |       525 |       528 |       528 |        54 |
|                  jbird                   |       215 |       215 |       215 |       215 |       215 |       219 |       219 |       133 |
|                    Δ                     |      -309 |      -310 |      -310 |      -310 |      -310 |      -309 |      -309 |        79 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        79 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        54 |
|                  jbird                   |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       133 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |        79 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |        79 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       229 |       233 |       242 |       253 |       269 |       316 |      4172 |
|                  jbird                   |       141 |       144 |       146 |       154 |       159 |       171 |       204 |      6541 |
|                    Δ                     |       -77 |       -85 |       -87 |       -88 |       -94 |       -98 |      -112 |      2369 |
|              Improvement %               |        35 |        37 |        37 |        36 |        37 |        36 |        35 |      2369 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       220 |       230 |       234 |       244 |       254 |       269 |       311 |      4172 |
|                  jbird                   |       142 |       146 |       148 |       156 |       161 |       169 |       196 |      6541 |
|                    Δ                     |       -78 |       -84 |       -86 |       -88 |       -93 |      -100 |      -115 |      2369 |
|              Improvement %               |        35 |        37 |        37 |        36 |        37 |        37 |        37 |      2369 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4590 |      4375 |      4303 |      4135 |      3961 |      3713 |      3163 |      4172 |
|                  jbird                   |      7109 |      6955 |      6843 |      6507 |      6299 |      5863 |      4895 |      6541 |
|                    Δ                     |      2519 |      2580 |      2540 |      2372 |      2338 |      2150 |      1732 |      2369 |
|              Improvement %               |        55 |        59 |        59 |        57 |        59 |        58 |        55 |      2369 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      4172 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      6541 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4172 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6541 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4172 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6541 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4172 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6541 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2369 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2369 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4172 |
|                  jbird                   |       244 |       244 |       244 |       244 |       244 |       244 |       244 |      6541 |
|                    Δ                     |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |      2369 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        40 |      2369 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6584 |      6586 |      6586 |      6586 |      6590 |      6705 |      6824 |      4172 |
|                  jbird                   |      4031 |      4033 |      4033 |      4033 |      4033 |      4084 |      4102 |      6541 |
|                    Δ                     |     -2553 |     -2553 |     -2553 |     -2553 |     -2557 |     -2621 |     -2722 |      2369 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        40 |      2369 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4172 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6541 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2369 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2369 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1251 |      1308 |      1327 |      1350 |      1367 |      1404 |      1530 |       750 |
|                  jbird                   |        52 |        53 |        53 |        55 |        56 |        66 |       102 |     17376 |
|                    Δ                     |     -1199 |     -1255 |     -1274 |     -1295 |     -1311 |     -1338 |     -1428 |     16626 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        95 |        93 |     16626 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1253 |      1309 |      1329 |      1351 |      1368 |      1401 |      1533 |       750 |
|                  jbird                   |        54 |        55 |        55 |        57 |        57 |        67 |       104 |     17376 |
|                    Δ                     |     -1199 |     -1254 |     -1274 |     -1294 |     -1311 |     -1334 |     -1429 |     16626 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        95 |        93 |     16626 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       799 |       765 |       754 |       741 |       732 |       713 |       654 |       750 |
|                  jbird                   |     19108 |     18911 |     18767 |     18159 |     18015 |     15255 |      9784 |     17376 |
|                    Δ                     |     18309 |     18146 |     18013 |     17418 |     17283 |     14542 |      9130 |     16626 |
|              Improvement %               |      2291 |      2372 |      2389 |      2351 |      2361 |      2040 |      1396 |     16626 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       750 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     17376 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     16626 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     16626 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       750 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17376 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16626 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       750 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17376 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16626 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       750 |
|                  jbird                   |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     17376 |
|                    Δ                     |    -20024 |    -20024 |    -20024 |    -20024 |    -20024 |    -20024 |    -20024 |     16626 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16626 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       750 |
|                  jbird                   |       332 |       332 |       332 |       332 |       332 |       332 |       332 |     17376 |
|                    Δ                     |     -1454 |     -1454 |     -1454 |     -1454 |     -1454 |     -1454 |     -1454 |     16626 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     16626 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     42030 |     42041 |     42041 |     42041 |     42074 |     42729 |     42888 |       750 |
|                  jbird                   |      1542 |      1543 |      1543 |      1543 |      1543 |      1550 |      1682 |     17376 |
|                    Δ                     |    -40488 |    -40498 |    -40498 |    -40498 |    -40531 |    -41179 |    -41206 |     16626 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     16626 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       750 |
|                  jbird                   |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     17376 |
|                    Δ                     |    -20024 |    -20024 |    -20024 |    -20024 |    -20024 |    -20024 |    -20024 |     16626 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16626 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     31215 |     31736 |     31932 |     32276 |     32915 |     33158 |     33158 |        32 |
|                  jbird                   |      6429 |      6664 |      6701 |      7000 |      7139 |      7266 |      7474 |       147 |
|                    Δ                     |    -24786 |    -25072 |    -25231 |    -25276 |    -25776 |    -25892 |    -25684 |       115 |
|              Improvement %               |        79 |        79 |        79 |        78 |        78 |        78 |        77 |       115 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     31198 |     31719 |     31916 |     32260 |     32899 |     33150 |     33150 |        32 |
|                  jbird                   |      8134 |      8380 |      8421 |      8798 |      8888 |      9331 |      9510 |       147 |
|                    Δ                     |    -23064 |    -23339 |    -23495 |    -23462 |    -24011 |    -23819 |    -23640 |       115 |
|              Improvement %               |        74 |        74 |        74 |        73 |        73 |        72 |        71 |       115 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        31 |        31 |        30 |        30 |        30 |        32 |
|                  jbird                   |       156 |       150 |       149 |       143 |       140 |       138 |       134 |       147 |
|                    Δ                     |       124 |       118 |       118 |       112 |       110 |       108 |       104 |       115 |
|              Improvement %               |       388 |       369 |       381 |       361 |       367 |       360 |       347 |       115 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        33 |        33 |        33 |        33 |        33 |        33 |        32 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       147 |
|                    Δ                     |         3 |         5 |         5 |         5 |         5 |         5 |         5 |       115 |
|              Improvement %               |        -9 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       115 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        32 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        32 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        32 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       147 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |       115 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |       115 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        32 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       147 |
|                    Δ                     |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       115 |
|              Improvement %               |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       115 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       927 |       927 |       927 |       927 |       927 |       928 |       928 |        32 |
|                  jbird                   |       262 |       262 |       262 |       262 |       262 |       266 |       266 |       147 |
|                    Δ                     |      -665 |      -665 |      -665 |      -665 |      -665 |      -662 |      -662 |       115 |
|              Improvement %               |        72 |        72 |        72 |        72 |        72 |        71 |        71 |       115 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        32 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       147 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |       115 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |       115 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       795 |       819 |       841 |       918 |       968 |      1248 |      1263 |      1128 |
|                  jbird                   |        37 |        38 |        39 |        40 |        41 |        47 |        73 |     23503 |
|                    Δ                     |      -758 |      -781 |      -802 |      -878 |      -927 |     -1201 |     -1190 |     22375 |
|              Improvement %               |        95 |        95 |        95 |        96 |        96 |        96 |        94 |     22375 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       797 |       821 |       842 |       920 |       969 |      1251 |      1266 |      1128 |
|                  jbird                   |        38 |        40 |        41 |        41 |        42 |        49 |        72 |     23503 |
|                    Δ                     |      -759 |      -781 |      -801 |      -879 |      -927 |     -1202 |     -1194 |     22375 |
|              Improvement %               |        95 |        95 |        95 |        96 |        96 |        96 |        94 |     22375 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1258 |      1221 |      1189 |      1090 |      1034 |       802 |       792 |      1128 |
|                  jbird                   |     27335 |     26127 |     25711 |     25247 |     24671 |     21343 |     13785 |     23503 |
|                    Δ                     |     26077 |     24906 |     24522 |     24157 |     23637 |     20541 |     12993 |     22375 |
|              Improvement %               |      2073 |      2040 |      2062 |      2216 |      2286 |      2561 |      1641 |     22375 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1128 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     23503 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     22375 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     22375 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1128 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23503 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22375 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1128 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23503 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22375 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1128 |
|                  jbird                   |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     23503 |
|                    Δ                     |    -11423 |    -11423 |    -11423 |    -11423 |    -11423 |    -11423 |    -11423 |     22375 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     22375 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1128 |
|                  jbird                   |       195 |       195 |       195 |       195 |       195 |       195 |       195 |     23503 |
|                    Δ                     |      -880 |      -880 |      -880 |      -880 |      -880 |      -880 |      -880 |     22375 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     22375 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     25154 |     25166 |     25166 |     25166 |     25182 |     25543 |     25675 |      1128 |
|                  jbird                   |      1123 |      1123 |      1123 |      1123 |      1123 |      1127 |      1208 |     23503 |
|                    Δ                     |    -24031 |    -24043 |    -24043 |    -24043 |    -24059 |    -24416 |    -24467 |     22375 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |     22375 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1128 |
|                  jbird                   |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     23503 |
|                    Δ                     |    -11423 |    -11423 |    -11423 |    -11423 |    -11423 |    -11423 |    -11423 |     22375 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     22375 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       442 |       465 |       481 |       514 |       582 |       608 |       625 |      1989 |
|                  jbird                   |        29 |        30 |        30 |        31 |        32 |        36 |        83 |     29390 |
|                    Δ                     |      -413 |      -435 |      -451 |      -483 |      -550 |      -572 |      -542 |     27401 |
|              Improvement %               |        93 |        94 |        94 |        94 |        95 |        94 |        87 |     27401 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       444 |       467 |       483 |       508 |       583 |       609 |       626 |      1989 |
|                  jbird                   |        30 |        31 |        32 |        33 |        34 |        38 |        78 |     29390 |
|                    Δ                     |      -414 |      -436 |      -451 |      -475 |      -549 |      -571 |      -548 |     27401 |
|              Improvement %               |        93 |        93 |        93 |        94 |        94 |        94 |        88 |     27401 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2261 |      2149 |      2081 |      1947 |      1721 |      1645 |      1601 |      1989 |
|                  jbird                   |     35036 |     33567 |     32895 |     32095 |     31375 |     28111 |     12060 |     29390 |
|                    Δ                     |     32775 |     31418 |     30814 |     30148 |     29654 |     26466 |     10459 |     27401 |
|              Improvement %               |      1450 |      1462 |      1481 |      1548 |      1723 |      1609 |       653 |     27401 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1989 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     29390 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     27401 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     27401 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1989 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29390 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27401 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27401 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1989 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29390 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27401 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27401 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      1989 |
|                  jbird                   |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     29390 |
|                    Δ                     |     -5573 |     -5573 |     -5573 |     -5573 |     -5573 |     -5573 |     -5573 |     27401 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     27401 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      1989 |
|                  jbird                   |       101 |       101 |       101 |       101 |       101 |       101 |       101 |     29390 |
|                    Δ                     |      -458 |      -458 |      -458 |      -458 |      -458 |      -458 |      -458 |     27401 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     27401 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12627 |     12632 |     12632 |     12632 |     12640 |     12820 |     12921 |      1989 |
|                  jbird                   |       894 |       894 |       894 |       894 |       894 |       894 |       930 |     29390 |
|                    Δ                     |    -11733 |    -11738 |    -11738 |    -11738 |    -11746 |    -11926 |    -11991 |     27401 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |     27401 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      1989 |
|                  jbird                   |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     29390 |
|                    Δ                     |     -5573 |     -5573 |     -5573 |     -5573 |     -5573 |     -5573 |     -5573 |     27401 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     27401 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     32416 |     36031 |     36895 |     43967 |     44223 |     48799 |    107958 |     23612 |
|                  jbird                   |      7542 |      8167 |      8295 |      8543 |      8671 |      9047 |     47208 |     85596 |
|                    Δ                     |    -24874 |    -27864 |    -28600 |    -35424 |    -35552 |    -39752 |    -60750 |     61984 |
|              Improvement %               |        77 |        77 |        78 |        81 |        80 |        81 |        56 |     61984 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        38 |        38 |        45 |        46 |        50 |       100 |     23612 |
|                  jbird                   |         9 |        10 |        10 |        10 |        10 |        11 |        49 |     85596 |
|                    Δ                     |       -25 |       -28 |       -28 |       -35 |       -36 |       -39 |       -51 |     61984 |
|              Improvement %               |        74 |        74 |        74 |        78 |        78 |        78 |        51 |     61984 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        28 |        27 |        23 |        23 |        20 |         9 |     23612 |
|                  jbird                   |       133 |       122 |       121 |       117 |       115 |       111 |        21 |     85596 |
|                    Δ                     |       102 |        94 |        94 |        94 |        92 |        91 |        12 |     61984 |
|              Improvement %               |       329 |       336 |       348 |       409 |       400 |       455 |       133 |     61984 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     23612 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     85596 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     61984 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     61984 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85596 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     61984 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     61984 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85596 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     61984 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     61984 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     23612 |
|                  jbird                   |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     85596 |
|                    Δ                     |      -172 |      -172 |      -172 |      -172 |      -172 |      -172 |      -172 |     61984 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     61984 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     23612 |
|                  jbird                   |        73 |        73 |        73 |        73 |        73 |        73 |        73 |     85596 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     61984 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     61984 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1031 |      1031 |      1031 |      1031 |      1031 |      1037 |      1066 |     23612 |
|                  jbird                   |       203 |       203 |       203 |       203 |       203 |       204 |       239 |     85596 |
|                    Δ                     |      -828 |      -828 |      -828 |      -828 |      -828 |      -833 |      -827 |     61984 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        78 |     61984 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     23612 |
|                  jbird                   |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     85596 |
|                    Δ                     |      -172 |      -172 |      -172 |      -172 |      -172 |      -172 |      -172 |     61984 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     61984 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3081 |      3127 |      3148 |      3170 |      3195 |      3301 |      3365 |       317 |
|                  jbird                   |      1375 |      1402 |      1413 |      1424 |      1435 |      1498 |      1603 |       705 |
|                    Δ                     |     -1706 |     -1725 |     -1735 |     -1746 |     -1760 |     -1803 |     -1762 |       388 |
|              Improvement %               |        55 |        55 |        55 |        55 |        55 |        55 |        52 |       388 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3082 |      3129 |      3148 |      3172 |      3195 |      3301 |      3367 |       317 |
|                  jbird                   |      1791 |      1827 |      1839 |      1850 |      1864 |      1928 |      2115 |       705 |
|                    Δ                     |     -1291 |     -1302 |     -1309 |     -1322 |     -1331 |     -1373 |     -1252 |       388 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        37 |       388 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       325 |       320 |       318 |       316 |       313 |       303 |       297 |       317 |
|                  jbird                   |       727 |       714 |       708 |       703 |       697 |       668 |       624 |       705 |
|                    Δ                     |       402 |       394 |       390 |       387 |       384 |       365 |       327 |       388 |
|              Improvement %               |       124 |       123 |       123 |       122 |       123 |       120 |       110 |       388 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       317 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       705 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       388 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       388 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       317 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       388 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       388 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       317 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       705 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       388 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       388 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       317 |
|                  jbird                   |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       705 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       388 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |       388 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       317 |
|                  jbird                   |      2703 |      2712 |      2712 |      2712 |      2712 |      2712 |      2712 |       705 |
|                    Δ                     |      -340 |      -331 |      -331 |      -331 |      -331 |      -331 |      -331 |       388 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       388 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        77 |        77 |        77 |        77 |        77 |        78 |        78 |       317 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        38 |        39 |       705 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       388 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        50 |       388 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       317 |
|                  jbird                   |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       705 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       388 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |       388 |

<p>
</details>

