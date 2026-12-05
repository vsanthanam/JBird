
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
|                foundation                |      3472 |      3621 |      3686 |      3748 |      3807 |      3994 |      4021 |       271 |
|                  jbird                   |      3563 |      3662 |      3717 |      3752 |      3803 |      3944 |      4193 |       269 |
|                    Δ                     |        91 |        41 |        31 |         4 |        -4 |       -50 |       172 |        -2 |
|              Improvement %               |        -3 |        -1 |        -1 |         0 |         0 |         1 |        -4 |        -2 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3477 |      3619 |      3688 |      3748 |      3811 |      3996 |      4025 |       271 |
|                  jbird                   |      3565 |      3664 |      3717 |      3756 |      3811 |      3946 |      4197 |       269 |
|                    Δ                     |        88 |        45 |        29 |         8 |         0 |       -50 |       172 |        -2 |
|              Improvement %               |        -3 |        -1 |        -1 |         0 |         0 |         1 |        -4 |        -2 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       288 |       276 |       271 |       267 |       263 |       250 |       249 |       271 |
|                  jbird                   |       281 |       273 |       269 |       267 |       263 |       254 |       238 |       269 |
|                    Δ                     |        -7 |        -3 |        -2 |         0 |         0 |         4 |       -11 |        -2 |
|              Improvement %               |        -2 |        -1 |        -1 |         0 |         0 |         2 |        -4 |        -2 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       271 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       269 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |        -2 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -2 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       271 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -2 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -2 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       271 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -2 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -2 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       271 |
|                  jbird                   |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       269 |
|                    Δ                     |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        -2 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |        -2 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       271 |
|                  jbird                   |      5701 |      5701 |      5701 |      5701 |      5701 |      5701 |      5701 |       269 |
|                    Δ                     |      1109 |      1109 |      1109 |      1109 |      1109 |      1109 |      1109 |        -2 |
|              Improvement %               |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |        -2 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       103 |       103 |       103 |       104 |       107 |       108 |       271 |
|                  jbird                   |       103 |       104 |       104 |       104 |       104 |       107 |       109 |       269 |
|                    Δ                     |         0 |         1 |         1 |         1 |         0 |         0 |         1 |        -2 |
|              Improvement %               |         0 |        -1 |        -1 |        -1 |         0 |         0 |        -1 |        -2 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       271 |
|                  jbird                   |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       269 |
|                    Δ                     |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        -2 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |        -2 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       857 |       897 |       916 |       936 |       974 |      1021 |      1041 |      1080 |
|                  jbird                   |       936 |       974 |       998 |      1228 |      1289 |      1740 |      6549 |       906 |
|                    Δ                     |        79 |        77 |        82 |       292 |       315 |       719 |      5508 |      -174 |
|              Improvement %               |        -9 |        -9 |        -9 |       -31 |       -32 |       -70 |      -529 |      -174 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       899 |       918 |       937 |       975 |      1023 |      1043 |      1080 |
|                  jbird                   |       938 |       977 |      1001 |      1229 |      1271 |      1394 |      1675 |       906 |
|                    Δ                     |        79 |        78 |        83 |       292 |       296 |       371 |       632 |      -174 |
|              Improvement %               |        -9 |        -9 |        -9 |       -31 |       -30 |       -36 |       -61 |      -174 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1167 |      1116 |      1092 |      1069 |      1026 |       980 |       961 |      1080 |
|                  jbird                   |      1069 |      1027 |      1002 |       815 |       776 |       575 |       153 |       906 |
|                    Δ                     |       -98 |       -89 |       -90 |      -254 |      -250 |      -405 |      -808 |      -174 |
|              Improvement %               |        -8 |        -8 |        -8 |       -24 |       -24 |       -41 |       -84 |      -174 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1080 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       906 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      -174 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      -174 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1080 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       906 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -174 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1080 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       906 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -174 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1080 |
|                  jbird                   |     10582 |     10582 |     10582 |     10582 |     10582 |     10582 |     10582 |       906 |
|                    Δ                     |      5547 |      5547 |      5547 |      5547 |      5547 |      5547 |      5547 |      -174 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -174 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1080 |
|                  jbird                   |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |       906 |
|                    Δ                     |       134 |       134 |       134 |       134 |       134 |       134 |       134 |      -174 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      -174 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1080 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        27 |        28 |       906 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         1 |      -174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |        -4 |      -174 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1080 |
|                  jbird                   |     10582 |     10582 |     10582 |     10582 |     10582 |     10582 |     10582 |       906 |
|                    Δ                     |      5547 |      5547 |      5547 |      5547 |      5547 |      5547 |      5547 |      -174 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -174 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1714 |      1750 |      1773 |      1802 |      1828 |      1875 |      2009 |       560 |
|                  jbird                   |      1772 |      1858 |      1919 |      2415 |      2562 |      3324 |      6604 |       472 |
|                    Δ                     |        58 |       108 |       146 |       613 |       734 |      1449 |      4595 |       -88 |
|              Improvement %               |        -3 |        -6 |        -8 |       -34 |       -40 |       -77 |      -229 |       -88 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1716 |      1753 |      1775 |      1804 |      1831 |      1877 |      2013 |       560 |
|                  jbird                   |      1774 |      1859 |      1922 |      2404 |      2484 |      2619 |      3338 |       472 |
|                    Δ                     |        58 |       106 |       147 |       600 |       653 |       742 |      1325 |       -88 |
|              Improvement %               |        -3 |        -6 |        -8 |       -33 |       -36 |       -40 |       -66 |       -88 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       583 |       571 |       564 |       555 |       547 |       533 |       498 |       560 |
|                  jbird                   |       564 |       539 |       521 |       414 |       390 |       301 |       151 |       472 |
|                    Δ                     |       -19 |       -32 |       -43 |      -141 |      -157 |      -232 |      -347 |       -88 |
|              Improvement %               |        -3 |        -6 |        -8 |       -25 |       -29 |       -44 |       -70 |       -88 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       560 |
|                  jbird                   |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       472 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       -88 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       -88 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       560 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       472 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -88 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -88 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       560 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       472 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -88 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -88 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       560 |
|                  jbird                   |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       472 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       -88 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |       -88 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       560 |
|                  jbird                   |      2845 |      2845 |      2845 |      2845 |      2845 |      2845 |      2845 |       472 |
|                    Δ                     |       459 |       459 |       459 |       459 |       459 |       459 |       459 |       -88 |
|              Improvement %               |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -88 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        52 |        52 |        52 |        54 |        54 |       560 |
|                  jbird                   |        52 |        52 |        52 |        52 |        52 |        53 |        55 |       472 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |        -1 |         1 |       -88 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         2 |        -2 |       -88 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       560 |
|                  jbird                   |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       472 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       -88 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |       -88 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        18 |        20 |        20 |        56 |
|                  jbird                   |        18 |        19 |        20 |        22 |        25 |        27 |        27 |        48 |
|                    Δ                     |         0 |         1 |         2 |         4 |         7 |         7 |         7 |        -8 |
|              Improvement %               |         0 |        -6 |       -11 |       -22 |       -39 |       -35 |       -35 |        -8 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        18 |        20 |        20 |        56 |
|                  jbird                   |        18 |        19 |        20 |        22 |        24 |        26 |        26 |        48 |
|                    Δ                     |         0 |         1 |         2 |         4 |         6 |         6 |         6 |        -8 |
|              Improvement %               |         0 |        -6 |       -11 |       -22 |       -33 |       -30 |       -30 |        -8 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        57 |        56 |        56 |        55 |        54 |        51 |        51 |        56 |
|                  jbird                   |        54 |        52 |        50 |        44 |        40 |        37 |        37 |        48 |
|                    Δ                     |        -3 |        -4 |        -6 |       -11 |       -14 |       -14 |       -14 |        -8 |
|              Improvement %               |        -5 |        -7 |       -11 |       -20 |       -26 |       -27 |       -27 |        -8 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        36 |        36 |        36 |        36 |        36 |        36 |        56 |
|                  jbird                   |        38 |        46 |        46 |        47 |        47 |        47 |        47 |        48 |
|                    Δ                     |         3 |        10 |        10 |        11 |        11 |        11 |        11 |        -8 |
|              Improvement %               |        -9 |       -28 |       -28 |       -31 |       -31 |       -31 |       -31 |        -8 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        48 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -8 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -8 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        48 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -8 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -8 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       211 |       211 |       211 |       211 |       211 |       211 |       211 |        48 |
|                    Δ                     |       111 |       111 |       111 |       111 |       111 |       111 |       111 |        -8 |
|              Improvement %               |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |        -8 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        56 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        28 |        48 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |        -8 |
|              Improvement %               |       -33 |       -33 |       -33 |       -33 |       -33 |       -33 |       -33 |        -8 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       517 |       517 |       517 |       517 |       517 |       528 |       528 |        56 |
|                  jbird                   |       517 |       518 |       519 |       521 |       521 |       526 |       526 |        48 |
|                    Δ                     |         0 |         1 |         2 |         4 |         4 |        -2 |        -2 |        -8 |
|              Improvement %               |         0 |         0 |         0 |        -1 |        -1 |         0 |         0 |        -8 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       211 |       211 |       211 |       211 |       211 |       211 |       211 |        48 |
|                    Δ                     |       111 |       111 |       111 |       111 |       111 |       111 |       111 |        -8 |
|              Improvement %               |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |        -8 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       215 |       230 |       234 |       237 |       241 |       292 |       542 |      4187 |
|                  jbird                   |       226 |       235 |       240 |       246 |       257 |       348 |       572 |      3994 |
|                    Δ                     |        11 |         5 |         6 |         9 |        16 |        56 |        30 |      -193 |
|              Improvement %               |        -5 |        -2 |        -3 |        -4 |        -7 |       -19 |        -6 |      -193 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       217 |       231 |       236 |       239 |       243 |       291 |       528 |      4187 |
|                  jbird                   |       228 |       237 |       242 |       249 |       259 |       345 |       563 |      3994 |
|                    Δ                     |        11 |         6 |         6 |        10 |        16 |        54 |        35 |      -193 |
|              Improvement %               |        -5 |        -3 |        -3 |        -4 |        -7 |       -19 |        -7 |      -193 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4658 |      4359 |      4283 |      4219 |      4151 |      3429 |      1844 |      4187 |
|                  jbird                   |      4416 |      4259 |      4167 |      4061 |      3891 |      2879 |      1750 |      3994 |
|                    Δ                     |      -242 |      -100 |      -116 |      -158 |      -260 |      -550 |       -94 |      -193 |
|              Improvement %               |        -5 |        -2 |        -3 |        -4 |        -6 |       -16 |        -5 |      -193 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        24 |        24 |        24 |        24 |      4187 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      3994 |
|                    Δ                     |         0 |         1 |         1 |         0 |         0 |         0 |         0 |      -193 |
|              Improvement %               |         0 |        -4 |        -4 |         0 |         0 |         0 |         0 |      -193 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4187 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3994 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -193 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -193 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4187 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3994 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -193 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -193 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4187 |
|                  jbird                   |      2654 |      2654 |      2654 |      2654 |      2654 |      2654 |      2654 |      3994 |
|                    Δ                     |      1381 |      1381 |      1381 |      1381 |      1381 |      1381 |      1381 |      -193 |
|              Improvement %               |      -108 |      -108 |      -108 |      -108 |      -108 |      -108 |      -108 |      -193 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4187 |
|                  jbird                   |       353 |       353 |       353 |       353 |       353 |       353 |       353 |      3994 |
|                    Δ                     |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |      -193 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      -193 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6457 |      6459 |      6463 |      6463 |      6480 |      6660 |      6774 |      4187 |
|                  jbird                   |      6530 |      6541 |      6558 |      6566 |      6574 |      6779 |      6984 |      3994 |
|                    Δ                     |        73 |        82 |        95 |       103 |        94 |       119 |       210 |      -193 |
|              Improvement %               |        -1 |        -1 |        -1 |        -2 |        -1 |        -2 |        -3 |      -193 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4187 |
|                  jbird                   |      2654 |      2654 |      2654 |      2654 |      2654 |      2654 |      2654 |      3994 |
|                    Δ                     |      1381 |      1381 |      1381 |      1381 |      1381 |      1381 |      1381 |      -193 |
|              Improvement %               |      -108 |      -108 |      -108 |      -108 |      -108 |      -108 |      -108 |      -193 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1193 |      1239 |      1256 |      1305 |      1346 |      1483 |      1729 |       780 |
|                  jbird                   |      1798 |      1865 |      1892 |      1929 |      1959 |      2015 |      2077 |       525 |
|                    Δ                     |       605 |       626 |       636 |       624 |       613 |       532 |       348 |      -255 |
|              Improvement %               |       -51 |       -51 |       -51 |       -48 |       -46 |       -36 |       -20 |      -255 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1195 |      1241 |      1260 |      1306 |      1348 |      1481 |      1732 |       780 |
|                  jbird                   |      1801 |      1869 |      1895 |      1931 |      1962 |      2013 |      2080 |       525 |
|                    Δ                     |       606 |       628 |       635 |       625 |       614 |       532 |       348 |      -255 |
|              Improvement %               |       -51 |       -51 |       -50 |       -48 |       -46 |       -36 |       -20 |      -255 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       838 |       808 |       796 |       767 |       743 |       675 |       578 |       780 |
|                  jbird                   |       556 |       536 |       529 |       518 |       511 |       496 |       481 |       525 |
|                    Δ                     |      -282 |      -272 |      -267 |      -249 |      -232 |      -179 |       -97 |      -255 |
|              Improvement %               |       -34 |       -34 |       -34 |       -32 |       -31 |       -27 |       -17 |      -255 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        24 |        24 |        24 |        24 |        24 |       780 |
|                  jbird                   |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       525 |
|                    Δ                     |         0 |         2 |         1 |         1 |         1 |         1 |         1 |      -255 |
|              Improvement %               |         0 |        -9 |        -4 |        -4 |        -4 |        -4 |        -4 |      -255 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       780 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       525 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -255 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -255 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       780 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       525 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -255 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -255 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       780 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       525 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      -255 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |      -255 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       780 |
|                  jbird                   |      2833 |      2833 |      2833 |      2833 |      2833 |      2833 |      2833 |       525 |
|                    Δ                     |      1047 |      1047 |      1047 |      1047 |      1047 |      1047 |      1047 |      -255 |
|              Improvement %               |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |      -255 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |        39 |        39 |        39 |        39 |        40 |        42 |       780 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        57 |        60 |       525 |
|                    Δ                     |        17 |        17 |        17 |        17 |        17 |        17 |        18 |      -255 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -42 |       -43 |      -255 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       780 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       525 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      -255 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |      -255 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        30 |        30 |        30 |        31 |        33 |        33 |        33 |
|                  jbird                   |        45 |        45 |        46 |        46 |        46 |        47 |        47 |        22 |
|                    Δ                     |        16 |        15 |        16 |        16 |        15 |        14 |        14 |       -11 |
|              Improvement %               |       -55 |       -50 |       -53 |       -53 |       -48 |       -42 |       -42 |       -11 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        30 |        30 |        30 |        31 |        33 |        33 |        33 |
|                  jbird                   |        45 |        45 |        46 |        46 |        46 |        47 |        47 |        22 |
|                    Δ                     |        16 |        15 |        16 |        16 |        15 |        14 |        14 |       -11 |
|              Improvement %               |       -55 |       -50 |       -53 |       -53 |       -48 |       -42 |       -42 |       -11 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        33 |        33 |        32 |        30 |        30 |        33 |
|                  jbird                   |        22 |        22 |        22 |        22 |        22 |        21 |        21 |        22 |
|                    Δ                     |       -12 |       -12 |       -11 |       -11 |       -10 |        -9 |        -9 |       -11 |
|              Improvement %               |       -35 |       -35 |       -33 |       -33 |       -31 |       -30 |       -30 |       -11 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        33 |
|                  jbird                   |        35 |        35 |        35 |        35 |        35 |        35 |        35 |        22 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       -11 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -11 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        33 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -11 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -11 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        33 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -11 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -11 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        33 |
|                  jbird                   |       616 |       616 |       616 |       616 |       616 |       616 |       616 |        22 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       168 |       -11 |
|              Improvement %               |       -38 |       -38 |       -38 |       -38 |       -38 |       -38 |       -38 |       -11 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        33 |
|                  jbird                   |        84 |        84 |        84 |        84 |        84 |        84 |        84 |        22 |
|                    Δ                     |        52 |        52 |        52 |        52 |        52 |        52 |        52 |       -11 |
|              Improvement %               |      -162 |      -162 |      -162 |      -162 |      -162 |      -162 |      -162 |       -11 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       860 |       860 |       860 |       860 |       860 |       860 |        33 |
|                  jbird                   |      1309 |      1310 |      1310 |      1310 |      1310 |      1310 |      1310 |        22 |
|                    Δ                     |       450 |       450 |       450 |       450 |       450 |       450 |       450 |       -11 |
|              Improvement %               |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -11 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        33 |
|                  jbird                   |       616 |       616 |       616 |       616 |       616 |       616 |       616 |        22 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       168 |       -11 |
|              Improvement %               |       -38 |       -38 |       -38 |       -38 |       -38 |       -38 |       -38 |       -11 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       732 |       761 |       780 |       799 |       816 |       839 |       922 |      1273 |
|                  jbird                   |      1042 |      1084 |      1099 |      1118 |      1137 |      1166 |      1216 |       903 |
|                    Δ                     |       310 |       323 |       319 |       319 |       321 |       327 |       294 |      -370 |
|              Improvement %               |       -42 |       -42 |       -41 |       -40 |       -39 |       -39 |       -32 |      -370 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       734 |       763 |       781 |       800 |       817 |       839 |       925 |      1273 |
|                  jbird                   |      1044 |      1087 |      1101 |      1120 |      1139 |      1167 |      1220 |       903 |
|                    Δ                     |       310 |       324 |       320 |       320 |       322 |       328 |       295 |      -370 |
|              Improvement %               |       -42 |       -42 |       -41 |       -40 |       -39 |       -39 |       -32 |      -370 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1367 |      1314 |      1283 |      1253 |      1227 |      1192 |      1084 |      1273 |
|                  jbird                   |       960 |       922 |       910 |       895 |       880 |       858 |       822 |       903 |
|                    Δ                     |      -407 |      -392 |      -373 |      -358 |      -347 |      -334 |      -262 |      -370 |
|              Improvement %               |       -30 |       -30 |       -29 |       -29 |       -28 |       -28 |       -24 |      -370 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1273 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       903 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      -370 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      -370 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1273 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       903 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -370 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -370 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1273 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       903 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -370 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -370 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1273 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       903 |
|                    Δ                     |         6 |         6 |         6 |         6 |         6 |         6 |         6 |      -370 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |      -370 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1273 |
|                  jbird                   |      1547 |      1547 |      1547 |      1547 |      1547 |      1547 |      1547 |       903 |
|                    Δ                     |       472 |       472 |       472 |       472 |       472 |       472 |       472 |      -370 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |      -370 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        24 |        26 |      1273 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        36 |       903 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |         9 |        10 |      -370 |
|              Improvement %               |       -43 |       -43 |       -43 |       -43 |       -43 |       -38 |       -38 |      -370 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1273 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       903 |
|                    Δ                     |         6 |         6 |         6 |         6 |         6 |         6 |         6 |      -370 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |      -370 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       420 |       431 |       441 |       453 |       467 |       493 |       525 |      2233 |
|                  jbird                   |       562 |       589 |       602 |       618 |       664 |       844 |      1758 |      1610 |
|                    Δ                     |       142 |       158 |       161 |       165 |       197 |       351 |      1233 |      -623 |
|              Improvement %               |       -34 |       -37 |       -37 |       -36 |       -42 |       -71 |      -235 |      -623 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       422 |       433 |       443 |       454 |       468 |       494 |       517 |      2233 |
|                  jbird                   |       564 |       591 |       604 |       620 |       661 |       800 |       881 |      1610 |
|                    Δ                     |       142 |       158 |       161 |       166 |       193 |       306 |       364 |      -623 |
|              Improvement %               |       -34 |       -36 |       -36 |       -37 |       -41 |       -62 |       -70 |      -623 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2382 |      2319 |      2269 |      2211 |      2143 |      2028 |      1904 |      2233 |
|                  jbird                   |      1779 |      1699 |      1662 |      1619 |      1503 |      1185 |       569 |      1610 |
|                    Δ                     |      -603 |      -620 |      -607 |      -592 |      -640 |      -843 |     -1335 |      -623 |
|              Improvement %               |       -25 |       -27 |       -27 |       -27 |       -30 |       -42 |       -70 |      -623 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      2233 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1610 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      -623 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      -623 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2233 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1610 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -623 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -623 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2233 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1610 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -623 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -623 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2233 |
|                  jbird                   |      8355 |      8355 |      8355 |      8355 |      8355 |      8355 |      8355 |      1610 |
|                    Δ                     |      2773 |      2773 |      2773 |      2773 |      2773 |      2773 |      2773 |      -623 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |      -623 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2233 |
|                  jbird                   |       760 |       760 |       760 |       760 |       760 |       760 |       760 |      1610 |
|                    Δ                     |       201 |       201 |       201 |       201 |       201 |       201 |       201 |      -623 |
|              Improvement %               |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |      -623 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        12 |        12 |        12 |        12 |        12 |        12 |        13 |      2233 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        18 |        19 |      1610 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         6 |         6 |      -623 |
|              Improvement %               |       -42 |       -42 |       -42 |       -42 |       -42 |       -50 |       -46 |      -623 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2233 |
|                  jbird                   |      8355 |      8355 |      8355 |      8355 |      8355 |      8355 |      8355 |      1610 |
|                    Δ                     |      2773 |      2773 |      2773 |      2773 |      2773 |      2773 |      2773 |      -623 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |      -623 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        35 |        35 |        37 |        38 |        47 |        78 |     25166 |
|                  jbird                   |        23 |        24 |        25 |        25 |        26 |        27 |        85 |     35112 |
|                    Δ                     |       -11 |       -11 |       -10 |       -12 |       -12 |       -20 |         7 |      9946 |
|              Improvement %               |        32 |        31 |        29 |        32 |        32 |        43 |        -9 |      9946 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        37 |        37 |        39 |        40 |        49 |        72 |     25166 |
|                  jbird                   |        25 |        26 |        27 |        27 |        28 |        29 |        72 |     35112 |
|                    Δ                     |       -11 |       -11 |       -10 |       -12 |       -12 |       -20 |         0 |      9946 |
|              Improvement %               |        31 |        30 |        27 |        31 |        30 |        41 |         0 |      9946 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        28 |        27 |        27 |        21 |        13 |     25166 |
|                  jbird                   |        44 |        41 |        41 |        40 |        39 |        37 |        12 |     35112 |
|                    Δ                     |        15 |        12 |        13 |        13 |        12 |        16 |        -1 |      9946 |
|              Improvement %               |        52 |        41 |        46 |        48 |        44 |        76 |        -8 |      9946 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     25166 |
|                  jbird                   |        23 |        23 |        24 |        24 |        24 |        24 |        24 |     35112 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |      9946 |
|              Improvement %               |         0 |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |      9946 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25166 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     35112 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9946 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9946 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25166 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     35112 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9946 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9946 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25166 |
|                  jbird                   |       331 |       331 |       331 |       331 |       331 |       331 |       331 |     35112 |
|                    Δ                     |        77 |        77 |        77 |        77 |        77 |        77 |        77 |      9946 |
|              Improvement %               |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |      9946 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     25166 |
|                  jbird                   |        83 |        83 |        83 |        83 |        83 |        83 |        83 |     35112 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9946 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |      9946 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1002 |      1002 |      1003 |      1003 |      1005 |      1021 |      1060 |     25166 |
|                  jbird                   |       669 |       669 |       669 |       670 |       670 |       680 |       739 |     35112 |
|                    Δ                     |      -333 |      -333 |      -334 |      -333 |      -335 |      -341 |      -321 |      9946 |
|              Improvement %               |        33 |        33 |        33 |        33 |        33 |        33 |        30 |      9946 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25166 |
|                  jbird                   |       331 |       331 |       331 |       331 |       331 |       331 |       331 |     35112 |
|                    Δ                     |        77 |        77 |        77 |        77 |        77 |        77 |        77 |      9946 |
|              Improvement %               |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |      9946 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2932 |      2984 |      3002 |      3021 |      3043 |      3197 |      8988 |       330 |
|                  jbird                   |      3115 |      3213 |      3267 |      3332 |      3428 |      3877 |      4055 |       303 |
|                    Δ                     |       183 |       229 |       265 |       311 |       385 |       680 |     -4933 |       -27 |
|              Improvement %               |        -6 |        -8 |        -9 |       -10 |       -13 |       -21 |        55 |       -27 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2934 |      2986 |      3002 |      3021 |      3041 |      3197 |      3308 |       330 |
|                  jbird                   |      3118 |      3217 |      3269 |      3336 |      3428 |      3869 |      4057 |       303 |
|                    Δ                     |       184 |       231 |       267 |       315 |       387 |       672 |       749 |       -27 |
|              Improvement %               |        -6 |        -8 |        -9 |       -10 |       -13 |       -21 |       -23 |       -27 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       341 |       335 |       333 |       331 |       329 |       313 |       111 |       330 |
|                  jbird                   |       321 |       311 |       306 |       300 |       292 |       258 |       247 |       303 |
|                    Δ                     |       -20 |       -24 |       -27 |       -31 |       -37 |       -55 |       136 |       -27 |
|              Improvement %               |        -6 |        -7 |        -8 |        -9 |       -11 |       -18 |       123 |       -27 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       330 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       303 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       -27 |
|              Improvement %               |        -9 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       -27 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -27 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -27 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -27 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -27 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       330 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       303 |
|                    Δ                     |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       -27 |
|              Improvement %               |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |       -27 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       330 |
|                  jbird                   |      3951 |      3951 |      3951 |      3951 |      3951 |      3951 |      3951 |       303 |
|                    Δ                     |       908 |       908 |       908 |       908 |       908 |       908 |       908 |       -27 |
|              Improvement %               |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -27 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       330 |
|                  jbird                   |        78 |        78 |        78 |        78 |        79 |        80 |        80 |       303 |
|                    Δ                     |         3 |         3 |         3 |         3 |         4 |         3 |         2 |       -27 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -5 |        -4 |        -3 |       -27 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       330 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       303 |
|                    Δ                     |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       -27 |
|              Improvement %               |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |       -27 |

<p>
</details>

