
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
|                foundation                |      3600 |      3721 |      3777 |      3822 |      3873 |      4012 |      4282 |       265 |
|                  jbird                   |      3627 |      3711 |      3750 |      3803 |      3867 |      5267 |     10656 |       262 |
|                    Δ                     |        27 |       -10 |       -27 |       -19 |        -6 |      1255 |      6374 |        -3 |
|              Improvement %               |        -1 |         0 |         1 |         0 |         0 |       -31 |      -149 |        -3 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3601 |      3723 |      3779 |      3822 |      3873 |      4004 |      4284 |       265 |
|                  jbird                   |      3629 |      3713 |      3750 |      3801 |      3871 |      4907 |      5562 |       262 |
|                    Δ                     |        28 |       -10 |       -29 |       -21 |        -2 |       903 |      1278 |        -3 |
|              Improvement %               |        -1 |         0 |         1 |         1 |         0 |       -23 |       -30 |        -3 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       278 |       269 |       265 |       262 |       258 |       249 |       234 |       265 |
|                  jbird                   |       276 |       270 |       267 |       263 |       259 |       190 |        94 |       262 |
|                    Δ                     |        -2 |         1 |         2 |         1 |         1 |       -59 |      -140 |        -3 |
|              Improvement %               |        -1 |         0 |         1 |         0 |         0 |       -24 |       -60 |        -3 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        21 |        21 |        21 |        21 |        21 |        21 |       265 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        21 |        21 |       262 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |
|              Improvement %               |        -5 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       265 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       262 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       265 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       262 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       265 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       262 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |        -3 |
|              Improvement %               |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |        -3 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |      7129 |       265 |
|                  jbird                   |      6761 |      6762 |      7795 |      7809 |      7809 |      7809 |      7809 |       262 |
|                    Δ                     |      -368 |      -367 |       666 |       680 |       680 |       680 |       680 |        -3 |
|              Improvement %               |         5 |         5 |        -9 |       -10 |       -10 |       -10 |       -10 |        -3 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        91 |        91 |        91 |        91 |        91 |        92 |        93 |       265 |
|                  jbird                   |       102 |       102 |       102 |       102 |       102 |       107 |       107 |       262 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        15 |        14 |        -3 |
|              Improvement %               |       -12 |       -12 |       -12 |       -12 |       -12 |       -16 |       -15 |        -3 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       265 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       262 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |        -3 |
|              Improvement %               |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |        -3 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       911 |       946 |       964 |       990 |      1024 |      1100 |      1145 |      1024 |
|                  jbird                   |       904 |       926 |       939 |       962 |       978 |      1045 |      7772 |      1045 |
|                    Δ                     |        -7 |       -20 |       -25 |       -28 |       -46 |       -55 |      6627 |        21 |
|              Improvement %               |         1 |         2 |         3 |         3 |         4 |         5 |      -579 |        21 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       913 |       947 |       966 |       990 |      1025 |      1100 |      1147 |      1024 |
|                  jbird                   |       905 |       928 |       941 |       963 |       980 |      1047 |      1162 |      1045 |
|                    Δ                     |        -8 |       -19 |       -25 |       -27 |       -45 |       -53 |        15 |        21 |
|              Improvement %               |         1 |         2 |         3 |         3 |         4 |         5 |        -1 |        21 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1097 |      1058 |      1037 |      1010 |       977 |       910 |       873 |      1024 |
|                  jbird                   |      1107 |      1081 |      1065 |      1040 |      1022 |       957 |       129 |      1045 |
|                    Δ                     |        10 |        23 |        28 |        30 |        45 |        47 |      -744 |        21 |
|              Improvement %               |         1 |         2 |         3 |         3 |         5 |         5 |       -85 |        21 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      1024 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1045 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |        21 |
|              Improvement %               |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        21 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1024 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        21 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        21 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1024 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        21 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        21 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |      1024 |
|                  jbird                   |      6369 |      6369 |      6369 |      6369 |      6369 |      6369 |      6369 |      1045 |
|                    Δ                     |      2382 |      2382 |      2382 |      2382 |      2382 |      2382 |      2382 |        21 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |        21 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1761 |      1761 |      1761 |      1761 |      1761 |      1761 |      1761 |      1024 |
|                  jbird                   |      1948 |      1948 |      1948 |      1948 |      1948 |      1948 |      1948 |      1045 |
|                    Δ                     |       187 |       187 |       187 |       187 |       187 |       187 |       187 |        21 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |        21 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        24 |      1024 |
|                  jbird                   |        25 |        25 |        25 |        25 |        26 |        27 |        27 |      1045 |
|                    Δ                     |         2 |         2 |         2 |         2 |         3 |         4 |         3 |        21 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |       -13 |       -17 |       -12 |        21 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |      3987 |      1024 |
|                  jbird                   |      6369 |      6369 |      6369 |      6369 |      6369 |      6369 |      6369 |      1045 |
|                    Δ                     |      2382 |      2382 |      2382 |      2382 |      2382 |      2382 |      2382 |        21 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |        21 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1845 |      1898 |      1933 |      1987 |      2105 |      2183 |      2228 |       510 |
|                  jbird                   |      1793 |      1839 |      1858 |      1883 |      1905 |      2011 |      8424 |       532 |
|                    Δ                     |       -52 |       -59 |       -75 |      -104 |      -200 |      -172 |      6196 |        22 |
|              Improvement %               |         3 |         3 |         4 |         5 |        10 |         8 |      -278 |        22 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1847 |      1900 |      1936 |      1985 |      2107 |      2185 |      2230 |       510 |
|                  jbird                   |      1795 |      1841 |      1860 |      1881 |      1905 |      2013 |      2267 |       532 |
|                    Δ                     |       -52 |       -59 |       -76 |      -104 |      -202 |      -172 |        37 |        22 |
|              Improvement %               |         3 |         3 |         4 |         5 |        10 |         8 |        -2 |        22 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       542 |       527 |       517 |       503 |       475 |       458 |       449 |       510 |
|                  jbird                   |       558 |       544 |       538 |       531 |       525 |       497 |       119 |       532 |
|                    Δ                     |        16 |        17 |        21 |        28 |        50 |        39 |      -330 |        22 |
|              Improvement %               |         3 |         3 |         4 |         6 |        11 |         9 |       -73 |        22 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        17 |        17 |        17 |        17 |        17 |        17 |       510 |
|                  jbird                   |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       532 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       510 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       532 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       510 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       532 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        22 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |       510 |
|                  jbird                   |     12704 |     12707 |     12707 |     12707 |     12707 |     12707 |     12707 |       532 |
|                    Δ                     |      4755 |      4758 |      4758 |      4758 |      4758 |      4758 |      4758 |        22 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |        22 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3539 |      3539 |      3539 |      3539 |      3539 |      3539 |      3539 |       510 |
|                  jbird                   |      3372 |      3373 |      3373 |      3896 |      3896 |      3896 |      3896 |       532 |
|                    Δ                     |      -167 |      -166 |      -166 |       357 |       357 |       357 |       357 |        22 |
|              Improvement %               |         5 |         5 |         5 |       -10 |       -10 |       -10 |       -10 |        22 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        46 |        47 |       510 |
|                  jbird                   |        51 |        51 |        51 |        51 |        51 |        53 |        54 |       532 |
|                    Δ                     |         6 |         6 |         6 |         6 |         6 |         7 |         7 |        22 |
|              Improvement %               |       -13 |       -13 |       -13 |       -13 |       -13 |       -15 |       -15 |        22 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |       510 |
|                  jbird                   |     12704 |     12707 |     12707 |     12707 |     12707 |     12707 |     12707 |       532 |
|                    Δ                     |      4755 |      4758 |      4758 |      4758 |      4758 |      4758 |      4758 |        22 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |        22 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        19 |        19 |        20 |        20 |        21 |        21 |        52 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        20 |        20 |        53 |
|                    Δ                     |         0 |         0 |         0 |        -1 |        -1 |        -1 |        -1 |         1 |
|              Improvement %               |         0 |         0 |         0 |         5 |         5 |         5 |         5 |         1 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        19 |        19 |        20 |        20 |        21 |        21 |        52 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        20 |        20 |        53 |
|                    Δ                     |         0 |         0 |         0 |        -1 |        -1 |        -1 |        -1 |         1 |
|              Improvement %               |         0 |         0 |         0 |         5 |         5 |         5 |         5 |         1 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        54 |        53 |        52 |        51 |        50 |        47 |        47 |        52 |
|                  jbird                   |        54 |        53 |        53 |        52 |        52 |        50 |        50 |        53 |
|                    Δ                     |         0 |         0 |         1 |         1 |         2 |         3 |         3 |         1 |
|              Improvement %               |         0 |         0 |         2 |         2 |         4 |         6 |         6 |         1 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        52 |
|                  jbird                   |        44 |        49 |        49 |        49 |        49 |        49 |        49 |        53 |
|                    Δ                     |         0 |         4 |         4 |         4 |         4 |         4 |         4 |         1 |
|              Improvement %               |         0 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |         1 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        52 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        53 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         1 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         1 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        52 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        53 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         1 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         1 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        52 |
|                  jbird                   |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        53 |
|                    Δ                     |        48 |        48 |        48 |        48 |        48 |        48 |        48 |         1 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |         1 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        35 |        35 |        35 |        35 |        52 |
|                  jbird                   |        38 |        38 |        40 |        40 |        40 |        40 |        40 |        53 |
|                    Δ                     |         3 |         3 |         5 |         5 |         5 |         5 |         5 |         1 |
|              Improvement %               |        -9 |        -9 |       -14 |       -14 |       -14 |       -14 |       -14 |         1 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       451 |       451 |       451 |       451 |       451 |       453 |       453 |        52 |
|                  jbird                   |       510 |       510 |       510 |       510 |       510 |       517 |       517 |        53 |
|                    Δ                     |        59 |        59 |        59 |        59 |        59 |        64 |        64 |         1 |
|              Improvement %               |       -13 |       -13 |       -13 |       -13 |       -13 |       -14 |       -14 |         1 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        52 |
|                  jbird                   |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        53 |
|                    Δ                     |        48 |        48 |        48 |        48 |        48 |        48 |        48 |         1 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |         1 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       225 |       234 |       241 |       253 |       259 |       278 |       715 |      4035 |
|                  jbird                   |       223 |       231 |       236 |       245 |       251 |       268 |       293 |      4133 |
|                    Δ                     |        -2 |        -3 |        -5 |        -8 |        -8 |       -10 |      -422 |        98 |
|              Improvement %               |         1 |         1 |         2 |         3 |         3 |         4 |        59 |        98 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       227 |       236 |       242 |       254 |       261 |       279 |       596 |      4035 |
|                  jbird                   |       225 |       232 |       238 |       247 |       252 |       266 |       294 |      4133 |
|                    Δ                     |        -2 |        -4 |        -4 |        -7 |        -9 |       -13 |      -302 |        98 |
|              Improvement %               |         1 |         2 |         2 |         3 |         3 |         5 |        51 |        98 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4437 |      4279 |      4159 |      3961 |      3863 |      3597 |      1398 |      4035 |
|                  jbird                   |      4487 |      4343 |      4239 |      4085 |      3991 |      3731 |      3410 |      4133 |
|                    Δ                     |        50 |        64 |        80 |       124 |       128 |       134 |      2012 |        98 |
|              Improvement %               |         1 |         1 |         2 |         3 |         3 |         4 |       144 |        98 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      4035 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4133 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |        98 |
|              Improvement %               |        -8 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4035 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4133 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4035 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4133 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      4035 |
|                  jbird                   |      1603 |      1604 |      1604 |      1604 |      1604 |      1604 |      1604 |      4133 |
|                    Δ                     |       594 |       595 |       595 |       595 |       595 |       595 |       595 |        98 |
|              Improvement %               |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |        98 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       443 |       443 |       443 |       443 |       443 |       443 |       443 |      4035 |
|                  jbird                   |       419 |       469 |       469 |       469 |       469 |       469 |       469 |      4133 |
|                    Δ                     |       -24 |        26 |        26 |        26 |        26 |        26 |        26 |        98 |
|              Improvement %               |         5 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        98 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5649 |      5652 |      5652 |      5652 |      5652 |      5771 |      5852 |      4035 |
|                  jbird                   |      6375 |      6377 |      6377 |      6377 |      6377 |      6668 |      6727 |      4133 |
|                    Δ                     |       726 |       725 |       725 |       725 |       725 |       897 |       875 |        98 |
|              Improvement %               |       -13 |       -13 |       -13 |       -13 |       -13 |       -16 |       -15 |        98 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      4035 |
|                  jbird                   |      1603 |      1604 |      1604 |      1604 |      1604 |      1604 |      1604 |      4133 |
|                    Δ                     |       594 |       595 |       595 |       595 |       595 |       595 |       595 |        98 |
|              Improvement %               |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |        98 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       144 |       158 |       163 |       169 |       185 |       226 |       260 |      5880 |
|                  jbird                   |        94 |        97 |       100 |       102 |       107 |       122 |       142 |      9606 |
|                    Δ                     |       -50 |       -61 |       -63 |       -67 |       -78 |      -104 |      -118 |      3726 |
|              Improvement %               |        35 |        39 |        39 |        40 |        42 |        46 |        45 |      3726 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       146 |       160 |       165 |       171 |       186 |       228 |       252 |      5880 |
|                  jbird                   |        96 |        99 |       102 |       103 |       109 |       120 |       135 |      9606 |
|                    Δ                     |       -50 |       -61 |       -63 |       -68 |       -77 |      -108 |      -117 |      3726 |
|              Improvement %               |        34 |        38 |        38 |        40 |        41 |        47 |        46 |      3726 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6924 |      6335 |      6151 |      5911 |      5419 |      4423 |      3841 |      5880 |
|                  jbird                   |     10638 |     10327 |      9975 |      9855 |      9343 |      8231 |      7030 |      9606 |
|                    Δ                     |      3714 |      3992 |      3824 |      3944 |      3924 |      3808 |      3189 |      3726 |
|              Improvement %               |        54 |        63 |        62 |        67 |        72 |        86 |        83 |      3726 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5880 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9606 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5880 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9606 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5880 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9606 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      5880 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9606 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      3726 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |      3726 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       196 |       196 |       196 |       196 |       196 |       196 |       196 |      5880 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      9606 |
|                    Δ                     |       191 |       191 |       191 |       191 |       191 |       191 |       191 |      3726 |
|              Improvement %               |       -97 |       -97 |       -97 |       -97 |       -97 |       -97 |       -97 |      3726 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5067 |      5071 |      5071 |      5071 |      5071 |      5087 |      5107 |      5880 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2666 |      2763 |      9606 |
|                    Δ                     |     -2417 |     -2421 |     -2421 |     -2421 |     -2421 |     -2421 |     -2344 |      3726 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        46 |      3726 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      5880 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9606 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      3726 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |      3726 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        19 |        19 |        19 |        20 |        21 |        21 |        53 |
|                  jbird                   |        10 |        11 |        11 |        11 |        11 |        12 |        12 |        92 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -9 |        -9 |        -9 |        39 |
|              Improvement %               |        44 |        42 |        42 |        42 |        45 |        43 |        43 |        39 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        19 |        19 |        19 |        20 |        21 |        21 |        53 |
|                  jbird                   |        10 |        11 |        11 |        11 |        11 |        12 |        12 |        92 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -9 |        -9 |        -9 |        39 |
|              Improvement %               |        44 |        42 |        42 |        42 |        45 |        43 |        43 |        39 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        54 |        54 |        53 |        52 |        51 |        48 |        48 |        53 |
|                  jbird                   |        96 |        94 |        93 |        90 |        89 |        87 |        87 |        92 |
|                    Δ                     |        42 |        40 |        40 |        38 |        38 |        39 |        39 |        39 |
|              Improvement %               |        78 |        74 |        75 |        73 |        75 |        81 |        81 |        39 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        38 |        38 |        38 |        38 |        38 |        38 |        53 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |        92 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        53 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        92 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        53 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        92 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       257 |       257 |       257 |       257 |       257 |       257 |       257 |        53 |
|                  jbird                   |       159 |       159 |       159 |       159 |       159 |       159 |       159 |        92 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        39 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |        39 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        53 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        92 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        39 |
|              Improvement %               |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        39 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       556 |       556 |       556 |       556 |       556 |       565 |       565 |        53 |
|                  jbird                   |       326 |       326 |       326 |       326 |       326 |       327 |       327 |        92 |
|                    Δ                     |      -230 |      -230 |      -230 |      -230 |      -230 |      -238 |      -238 |        39 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        42 |        42 |        39 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       257 |       257 |       257 |       257 |       257 |       257 |       257 |        53 |
|                  jbird                   |       159 |       159 |       159 |       159 |       159 |       159 |       159 |        92 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        39 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |        39 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       169 |       177 |       181 |       188 |       206 |       213 |       243 |      5314 |
|                  jbird                   |        83 |        88 |        89 |        90 |        93 |       110 |       135 |     10770 |
|                    Δ                     |       -86 |       -89 |       -92 |       -98 |      -113 |      -103 |      -108 |      5456 |
|              Improvement %               |        51 |        50 |        51 |        52 |        55 |        48 |        44 |      5456 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       171 |       178 |       183 |       190 |       207 |       215 |       234 |      5314 |
|                  jbird                   |        85 |        90 |        91 |        92 |        94 |       108 |       129 |     10770 |
|                    Δ                     |       -86 |       -88 |       -92 |       -98 |      -113 |      -107 |      -105 |      5456 |
|              Improvement %               |        50 |        49 |        50 |        52 |        55 |        50 |        45 |      5456 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5923 |      5667 |      5531 |      5335 |      4855 |      4691 |      4110 |      5314 |
|                  jbird                   |     12024 |     11351 |     11239 |     11119 |     10815 |      9135 |      7433 |     10770 |
|                    Δ                     |      6101 |      5684 |      5708 |      5784 |      5960 |      4444 |      3323 |      5456 |
|              Improvement %               |       103 |       100 |       103 |       108 |       123 |        95 |        81 |      5456 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5314 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     10770 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5456 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5456 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5314 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10770 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5456 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5456 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5314 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10770 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5456 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5456 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      5314 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10770 |
|                    Δ                     |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |      5456 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      5456 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       426 |       426 |       426 |       426 |       426 |       426 |       426 |      5314 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10770 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |      5456 |
|              Improvement %               |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5456 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4735 |      4735 |      4735 |      4735 |      4735 |      4755 |      4995 |      5314 |
|                  jbird                   |      2001 |      2002 |      2002 |      2002 |      2002 |      2018 |      2108 |     10770 |
|                    Δ                     |     -2734 |     -2733 |     -2733 |     -2733 |     -2733 |     -2737 |     -2887 |      5456 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      5456 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      5314 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10770 |
|                    Δ                     |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |     -1401 |      5456 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      5456 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       208 |       215 |       220 |       227 |       235 |       287 |       953 |      4404 |
|                  jbird                   |       160 |       163 |       167 |       174 |       177 |       197 |       224 |      5796 |
|                    Δ                     |       -48 |       -52 |       -53 |       -53 |       -58 |       -90 |      -729 |      1392 |
|              Improvement %               |        23 |        24 |        24 |        23 |        25 |        31 |        76 |      1392 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       216 |       221 |       229 |       236 |       288 |       474 |      4404 |
|                  jbird                   |       161 |       165 |       169 |       176 |       179 |       195 |       226 |      5796 |
|                    Δ                     |       -49 |       -51 |       -52 |       -53 |       -57 |       -93 |      -248 |      1392 |
|              Improvement %               |        23 |        24 |        24 |        23 |        24 |        32 |        52 |      1392 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4810 |      4663 |      4559 |      4407 |      4263 |      3487 |      1049 |      4404 |
|                  jbird                   |      6266 |      6123 |      5987 |      5755 |      5659 |      5079 |      4468 |      5796 |
|                    Δ                     |      1456 |      1460 |      1428 |      1348 |      1396 |      1592 |      3419 |      1392 |
|              Improvement %               |        30 |        31 |        31 |        31 |        33 |        46 |       326 |      1392 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      4404 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      4404 |
|                  jbird                   |      2155 |      2155 |      2155 |      2155 |      2155 |      2155 |      2155 |      5796 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1392 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       332 |       332 |       332 |       332 |       332 |       332 |       332 |      4404 |
|                  jbird                   |       350 |       350 |       350 |       350 |       350 |       350 |       350 |      5796 |
|                    Δ                     |        18 |        18 |        18 |        18 |        18 |        18 |        18 |      1392 |
|              Improvement %               |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |      1392 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5559 |      5562 |      5562 |      5562 |      5562 |      5583 |      5940 |      4404 |
|                  jbird                   |      4254 |      4256 |      4256 |      4256 |      4256 |      4276 |      4649 |      5796 |
|                    Δ                     |     -1305 |     -1306 |     -1306 |     -1306 |     -1306 |     -1307 |     -1291 |      1392 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        22 |      1392 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      4404 |
|                  jbird                   |      2155 |      2155 |      2155 |      2155 |      2155 |      2155 |      2155 |      5796 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1392 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1392 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        86 |        92 |        97 |       108 |       222 |      3106 |     10166 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        40 |        65 |     29263 |
|                    Δ                     |       -45 |       -55 |       -61 |       -66 |       -77 |      -182 |     -3041 |     19097 |
|              Improvement %               |        60 |        64 |        66 |        68 |        71 |        82 |        98 |     19097 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        88 |        94 |        99 |       109 |       150 |       643 |     10166 |
|                  jbird                   |        32 |        32 |        32 |        32 |        33 |        43 |        69 |     29263 |
|                    Δ                     |       -44 |       -56 |       -62 |       -67 |       -76 |      -107 |      -574 |     19097 |
|              Improvement %               |        58 |        64 |        66 |        68 |        70 |        71 |        89 |     19097 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        12 |        11 |        10 |         9 |         5 |         0 |     10166 |
|                  jbird                   |        33 |        33 |        33 |        32 |        32 |        25 |        15 |     29263 |
|                    Δ                     |        20 |        21 |        22 |        22 |        23 |        20 |        15 |     19097 |
|              Improvement %               |       154 |       175 |       200 |       220 |       256 |       400 |         0 |     19097 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     10166 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     29263 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19097 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19097 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10166 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29263 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19097 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19097 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10166 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29263 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19097 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19097 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10166 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     29263 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     19097 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     19097 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       288 |       288 |       288 |       288 |       288 |       288 |       288 |     10166 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     29263 |
|                    Δ                     |       -53 |       -53 |       -53 |       -53 |       -53 |       -53 |       -53 |     19097 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |     19097 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1042 |      1043 |      1043 |      1043 |      1043 |      1175 |      3595 |     10166 |
|                  jbird                   |       862 |       862 |       863 |       863 |       863 |       867 |       964 |     29263 |
|                    Δ                     |      -180 |      -181 |      -180 |      -180 |      -180 |      -308 |     -2631 |     19097 |
|              Improvement %               |        17 |        17 |        17 |        17 |        17 |        26 |        73 |     19097 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10166 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     29263 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     19097 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     19097 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2410 |      2499 |      2542 |      2574 |      2609 |      2740 |      2846 |       393 |
|                  jbird                   |      2449 |      2556 |      2603 |      3189 |      3490 |      3754 |      3771 |       352 |
|                    Δ                     |        39 |        57 |        61 |       615 |       881 |      1014 |       925 |       -41 |
|              Improvement %               |        -2 |        -2 |        -2 |       -24 |       -34 |       -37 |       -33 |       -41 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2412 |      2501 |      2542 |      2576 |      2609 |      2738 |      2849 |       393 |
|                  jbird                   |      2451 |      2556 |      2599 |      3195 |      3490 |      3752 |      3777 |       352 |
|                    Δ                     |        39 |        55 |        57 |       619 |       881 |      1014 |       928 |       -41 |
|              Improvement %               |        -2 |        -2 |        -2 |       -24 |       -34 |       -37 |       -33 |       -41 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       415 |       400 |       394 |       389 |       383 |       365 |       351 |       393 |
|                  jbird                   |       408 |       391 |       384 |       313 |       287 |       266 |       265 |       352 |
|                    Δ                     |        -7 |        -9 |       -10 |       -76 |       -96 |       -99 |       -86 |       -41 |
|              Improvement %               |        -2 |        -2 |        -3 |       -20 |       -25 |       -27 |       -25 |       -41 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       393 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       352 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       -41 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -41 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       393 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       352 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -41 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -41 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       393 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       352 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -41 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -41 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |       393 |
|                  jbird                   |     11134 |     11134 |     11134 |     11134 |     11134 |     11134 |     11134 |       352 |
|                    Δ                     |      2973 |      2973 |      2973 |      2973 |      2973 |      2973 |      2973 |       -41 |
|              Improvement %               |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -41 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5066 |      5066 |      5066 |      5066 |      5066 |      5066 |      5066 |       393 |
|                  jbird                   |      4602 |      4602 |      4602 |      4602 |      4602 |      4602 |      4602 |       352 |
|                    Δ                     |      -464 |      -464 |      -464 |      -464 |      -464 |      -464 |      -464 |       -41 |
|              Improvement %               |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       -41 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        58 |        58 |        58 |        58 |        59 |        59 |       393 |
|                  jbird                   |        58 |        58 |        58 |        58 |        58 |        60 |        60 |       352 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         1 |         1 |       -41 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |        -2 |        -2 |       -41 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |       393 |
|                  jbird                   |     11134 |     11134 |     11134 |     11134 |     11134 |     11134 |     11134 |       352 |
|                    Δ                     |      2973 |      2973 |      2973 |      2973 |      2973 |      2973 |      2973 |       -41 |
|              Improvement %               |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -41 |

<p>
</details>

