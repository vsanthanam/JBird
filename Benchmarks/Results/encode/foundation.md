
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
|                foundation                |      3776 |      3912 |      4002 |      4073 |      4141 |      4383 |      4436 |       250 |
|                  jbird                   |      3960 |      4092 |      4155 |      4223 |      4321 |      5480 |      8512 |       238 |
|                    Δ                     |       184 |       180 |       153 |       150 |       180 |      1097 |      4076 |       -12 |
|              Improvement %               |        -5 |        -5 |        -4 |        -4 |        -4 |       -25 |       -92 |       -12 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3778 |      3912 |      4000 |      4067 |      4141 |      4379 |      4443 |       250 |
|                  jbird                   |      3956 |      4094 |      4155 |      4223 |      4321 |      5239 |      5714 |       238 |
|                    Δ                     |       178 |       182 |       155 |       156 |       180 |       860 |      1271 |       -12 |
|              Improvement %               |        -5 |        -5 |        -4 |        -4 |        -4 |       -20 |       -29 |       -12 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       265 |       256 |       250 |       246 |       242 |       228 |       225 |       250 |
|                  jbird                   |       252 |       244 |       241 |       237 |       231 |       182 |       117 |       238 |
|                    Δ                     |       -13 |       -12 |        -9 |        -9 |       -11 |       -46 |      -108 |       -12 |
|              Improvement %               |        -5 |        -5 |        -4 |        -4 |        -5 |       -20 |       -48 |       -12 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        21 |        21 |        21 |        21 |        21 |        21 |       250 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        21 |        21 |       238 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       -12 |
|              Improvement %               |        -5 |         0 |         0 |         0 |         0 |         0 |         0 |       -12 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       250 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       238 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -12 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -12 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       250 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       238 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -12 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -12 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       250 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       238 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       -12 |
|              Improvement %               |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -12 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6081 |      6083 |      7115 |      7129 |      7129 |      7129 |      7129 |       250 |
|                  jbird                   |      6761 |      6762 |      7809 |      7809 |      7809 |      7809 |      7809 |       238 |
|                    Δ                     |       680 |       679 |       694 |       680 |       680 |       680 |       680 |       -12 |
|              Improvement %               |       -11 |       -11 |       -10 |       -10 |       -10 |       -10 |       -10 |       -12 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        91 |        91 |        91 |        91 |        91 |        93 |        93 |       250 |
|                  jbird                   |       108 |       108 |       108 |       108 |       108 |       113 |       113 |       238 |
|                    Δ                     |        17 |        17 |        17 |        17 |        17 |        20 |        20 |       -12 |
|              Improvement %               |       -19 |       -19 |       -19 |       -19 |       -19 |       -22 |       -22 |       -12 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       250 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       238 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       -12 |
|              Improvement %               |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -12 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       942 |      1004 |      1026 |      1052 |      1070 |      1110 |      1209 |       970 |
|                  jbird                   |       956 |      1027 |      1044 |      1060 |      1077 |      1156 |      1239 |       948 |
|                    Δ                     |        14 |        23 |        18 |         8 |         7 |        46 |        30 |       -22 |
|              Improvement %               |        -1 |        -2 |        -2 |        -1 |        -1 |        -4 |        -2 |       -22 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       943 |      1006 |      1027 |      1054 |      1071 |      1114 |      1210 |       970 |
|                  jbird                   |       958 |      1029 |      1046 |      1061 |      1078 |      1153 |      1240 |       948 |
|                    Δ                     |        15 |        23 |        19 |         7 |         7 |        39 |        30 |       -22 |
|              Improvement %               |        -2 |        -2 |        -2 |        -1 |        -1 |        -4 |        -2 |       -22 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1062 |       996 |       975 |       951 |       935 |       901 |       827 |       970 |
|                  jbird                   |      1046 |       974 |       958 |       944 |       929 |       865 |       807 |       948 |
|                    Δ                     |       -16 |       -22 |       -17 |        -7 |        -6 |       -36 |       -20 |       -22 |
|              Improvement %               |        -2 |        -2 |        -2 |        -1 |        -1 |        -4 |        -2 |       -22 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |       970 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |       948 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       -22 |
|              Improvement %               |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       -22 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       970 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       948 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -22 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -22 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       970 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       948 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -22 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -22 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3988 |      3988 |      3988 |      3988 |      3988 |      3988 |      3988 |       970 |
|                  jbird                   |      6366 |      6367 |      6369 |      6369 |      6369 |      6369 |      6369 |       948 |
|                    Δ                     |      2378 |      2379 |      2381 |      2381 |      2381 |      2381 |      2381 |       -22 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -22 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1778 |      1778 |      1778 |      1778 |      1778 |      1778 |      1778 |       970 |
|                  jbird                   |      1685 |      1686 |      1931 |      1948 |      1948 |      1948 |      1948 |       948 |
|                    Δ                     |       -93 |       -92 |       153 |       170 |       170 |       170 |       170 |       -22 |
|              Improvement %               |         5 |         5 |        -9 |       -10 |       -10 |       -10 |       -10 |       -22 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        24 |       970 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        28 |        28 |       948 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         5 |         4 |       -22 |
|              Improvement %               |       -17 |       -17 |       -17 |       -17 |       -17 |       -22 |       -17 |       -22 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3988 |      3988 |      3988 |      3988 |      3988 |      3988 |      3988 |       970 |
|                  jbird                   |      6366 |      6367 |      6369 |      6369 |      6369 |      6369 |      6369 |       948 |
|                    Δ                     |      2378 |      2379 |      2381 |      2381 |      2381 |      2381 |      2381 |       -22 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -22 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1842 |      1943 |      1996 |      2059 |      2136 |      2236 |      2267 |       497 |
|                  jbird                   |      1953 |      2063 |      2093 |      2126 |      2175 |      2277 |      2417 |       476 |
|                    Δ                     |       111 |       120 |        97 |        67 |        39 |        41 |       150 |       -21 |
|              Improvement %               |        -6 |        -6 |        -5 |        -3 |        -2 |        -2 |        -7 |       -21 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1844 |      1945 |      1996 |      2060 |      2138 |      2238 |      2261 |       497 |
|                  jbird                   |      1948 |      2064 |      2094 |      2128 |      2175 |      2275 |      2419 |       476 |
|                    Δ                     |       104 |       119 |        98 |        68 |        37 |        37 |       158 |       -21 |
|              Improvement %               |        -6 |        -6 |        -5 |        -3 |        -2 |        -2 |        -7 |       -21 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       543 |       515 |       501 |       486 |       468 |       447 |       441 |       497 |
|                  jbird                   |       512 |       485 |       478 |       470 |       460 |       439 |       414 |       476 |
|                    Δ                     |       -31 |       -30 |       -23 |       -16 |        -8 |        -8 |       -27 |       -21 |
|              Improvement %               |        -6 |        -6 |        -5 |        -3 |        -2 |        -2 |        -6 |       -21 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        17 |        17 |        17 |        17 |        17 |        17 |       497 |
|                  jbird                   |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       476 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       -21 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       -21 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       476 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -21 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -21 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       476 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -21 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -21 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |       497 |
|                  jbird                   |     12706 |     12707 |     12707 |     12707 |     12707 |     12707 |     12707 |       476 |
|                    Δ                     |      4757 |      4758 |      4758 |      4758 |      4758 |      4758 |      4758 |       -21 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -21 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3539 |      3539 |      3539 |      3539 |      3539 |      3539 |      3539 |       497 |
|                  jbird                   |      3880 |      3881 |      3881 |      3896 |      3896 |      3896 |      3896 |       476 |
|                    Δ                     |       341 |       342 |       342 |       357 |       357 |       357 |       357 |       -21 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -21 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        46 |        47 |       497 |
|                  jbird                   |        54 |        54 |        54 |        54 |        54 |        56 |        57 |       476 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |        10 |        10 |       -21 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -22 |       -21 |       -21 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |      7949 |       497 |
|                  jbird                   |     12706 |     12707 |     12707 |     12707 |     12707 |     12707 |     12707 |       476 |
|                    Δ                     |      4757 |      4758 |      4758 |      4758 |      4758 |      4758 |      4758 |       -21 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -21 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        20 |        20 |        20 |        20 |        20 |        20 |        51 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        22 |        22 |        48 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         2 |         2 |        -3 |
|              Improvement %               |        -5 |        -5 |        -5 |        -5 |        -5 |       -10 |       -10 |        -3 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        20 |        20 |        20 |        20 |        20 |        20 |        51 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        22 |        22 |        48 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         2 |         2 |        -3 |
|              Improvement %               |        -5 |        -5 |        -5 |        -5 |        -5 |       -10 |       -10 |        -3 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        51 |        51 |        50 |        49 |        49 |        49 |        51 |
|                  jbird                   |        49 |        48 |        48 |        48 |        47 |        45 |        45 |        48 |
|                    Δ                     |        -3 |        -3 |        -3 |        -2 |        -2 |        -4 |        -4 |        -3 |
|              Improvement %               |        -6 |        -6 |        -6 |        -4 |        -4 |        -8 |        -8 |        -3 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        51 |
|                  jbird                   |        44 |        48 |        48 |        48 |        48 |        48 |        48 |        48 |
|                    Δ                     |         0 |         3 |         3 |         3 |         3 |         3 |         3 |        -3 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -3 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        51 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        48 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        51 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        48 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        -3 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        51 |
|                  jbird                   |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        48 |
|                    Δ                     |        48 |        48 |        48 |        48 |        48 |        48 |        48 |        -3 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |        -3 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        35 |        35 |        35 |        35 |        51 |
|                  jbird                   |        38 |        38 |        38 |        38 |        40 |        40 |        40 |        48 |
|                    Δ                     |         3 |         3 |         3 |         3 |         5 |         5 |         5 |        -3 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |       -14 |       -14 |       -14 |        -3 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       453 |       453 |       453 |       453 |       453 |       455 |       455 |        51 |
|                  jbird                   |       540 |       540 |       540 |       540 |       541 |       546 |       546 |        48 |
|                    Δ                     |        87 |        87 |        87 |        87 |        88 |        91 |        91 |        -3 |
|              Improvement %               |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |        -3 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        79 |        79 |        79 |        79 |        79 |        79 |        51 |
|                  jbird                   |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        48 |
|                    Δ                     |        48 |        48 |        48 |        48 |        48 |        48 |        48 |        -3 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |        -3 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       230 |       243 |       250 |       255 |       260 |       279 |       366 |      3946 |
|                  jbird                   |       241 |       259 |       263 |       270 |       277 |       299 |       410 |      3732 |
|                    Δ                     |        11 |        16 |        13 |        15 |        17 |        20 |        44 |      -214 |
|              Improvement %               |        -5 |        -7 |        -5 |        -6 |        -7 |        -7 |       -12 |      -214 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       232 |       245 |       252 |       256 |       261 |       275 |       368 |      3946 |
|                  jbird                   |       243 |       261 |       264 |       272 |       279 |       297 |       411 |      3732 |
|                    Δ                     |        11 |        16 |        12 |        16 |        18 |        22 |        43 |      -214 |
|              Improvement %               |        -5 |        -7 |        -5 |        -6 |        -7 |        -8 |       -12 |      -214 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4339 |      4111 |      4005 |      3929 |      3855 |      3591 |      2730 |      3946 |
|                  jbird                   |      4148 |      3863 |      3809 |      3711 |      3615 |      3345 |      2440 |      3732 |
|                    Δ                     |      -191 |      -248 |      -196 |      -218 |      -240 |      -246 |      -290 |      -214 |
|              Improvement %               |        -4 |        -6 |        -5 |        -6 |        -6 |        -7 |       -11 |      -214 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      3946 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      3732 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      -214 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |      -214 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3946 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3732 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -214 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -214 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3946 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3732 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -214 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -214 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      3946 |
|                  jbird                   |      1603 |      1603 |      1603 |      1605 |      1605 |      1605 |      1605 |      3732 |
|                    Δ                     |       594 |       594 |       594 |       596 |       596 |       596 |       596 |      -214 |
|              Improvement %               |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |      -214 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       443 |       443 |       443 |       443 |       443 |       443 |       443 |      3946 |
|                  jbird                   |       419 |       420 |       420 |       485 |       485 |       485 |       485 |      3732 |
|                    Δ                     |       -24 |       -23 |       -23 |        42 |        42 |        42 |        42 |      -214 |
|              Improvement %               |         5 |         5 |         5 |        -9 |        -9 |        -9 |        -9 |      -214 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5663 |      5665 |      5665 |      5665 |      5669 |      5796 |      5870 |      3946 |
|                  jbird                   |      6731 |      6734 |      6742 |      6742 |      6746 |      7037 |      7103 |      3732 |
|                    Δ                     |      1068 |      1069 |      1077 |      1077 |      1077 |      1241 |      1233 |      -214 |
|              Improvement %               |       -19 |       -19 |       -19 |       -19 |       -19 |       -21 |       -21 |      -214 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      1009 |      3946 |
|                  jbird                   |      1603 |      1603 |      1603 |      1605 |      1605 |      1605 |      1605 |      3732 |
|                    Δ                     |       594 |       594 |       594 |       596 |       596 |       596 |       596 |      -214 |
|              Improvement %               |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |      -214 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       150 |       163 |       167 |       170 |       174 |       193 |       262 |      5866 |
|                  jbird                   |      1985 |      2120 |      2161 |      2220 |      2286 |      2363 |      2446 |       460 |
|                    Δ                     |      1835 |      1957 |      1994 |      2050 |      2112 |      2170 |      2184 |     -5406 |
|              Improvement %               |     -1223 |     -1201 |     -1194 |     -1206 |     -1214 |     -1124 |      -834 |     -5406 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       164 |       169 |       172 |       176 |       190 |       264 |      5866 |
|                  jbird                   |      1987 |      2120 |      2161 |      2220 |      2288 |      2361 |      2450 |       460 |
|                    Δ                     |      1835 |      1956 |      1992 |      2048 |      2112 |      2171 |      2186 |     -5406 |
|              Improvement %               |     -1207 |     -1193 |     -1179 |     -1191 |     -1200 |     -1143 |      -828 |     -5406 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6650 |      6155 |      5995 |      5891 |      5751 |      5195 |      3817 |      5866 |
|                  jbird                   |       504 |       472 |       463 |       451 |       438 |       423 |       409 |       460 |
|                    Δ                     |     -6146 |     -5683 |     -5532 |     -5440 |     -5313 |     -4772 |     -3408 |     -5406 |
|              Improvement %               |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |       -89 |     -5406 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5866 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       460 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     -5406 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |     -5406 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5866 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       460 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5406 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5406 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5866 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       460 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5406 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5406 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      5866 |
|                  jbird                   |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       460 |
|                    Δ                     |     20017 |     20017 |     20017 |     20017 |     20017 |     20017 |     20017 |     -5406 |
|              Improvement %               |   -125106 |   -125106 |   -125106 |   -125106 |   -125106 |   -125106 |   -125106 |     -5406 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       196 |       196 |       196 |       196 |       196 |       196 |       196 |      5866 |
|                  jbird                   |      2274 |      2274 |      2274 |      2274 |      2274 |      2274 |      2274 |       460 |
|                    Δ                     |      2078 |      2078 |      2078 |      2078 |      2078 |      2078 |      2078 |     -5406 |
|              Improvement %               |     -1060 |     -1060 |     -1060 |     -1060 |     -1060 |     -1060 |     -1060 |     -5406 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5067 |      5071 |      5071 |      5071 |      5071 |      5087 |      5108 |      5866 |
|                  jbird                   |     63940 |     63963 |     63963 |     63963 |     63996 |     64029 |     66532 |       460 |
|                    Δ                     |     58873 |     58892 |     58892 |     58892 |     58925 |     58942 |     61424 |     -5406 |
|              Improvement %               |     -1162 |     -1161 |     -1161 |     -1161 |     -1162 |     -1159 |     -1203 |     -5406 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        16 |        16 |        16 |        16 |        16 |        16 |      5866 |
|                  jbird                   |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       460 |
|                    Δ                     |     20017 |     20017 |     20017 |     20017 |     20017 |     20017 |     20017 |     -5406 |
|              Improvement %               |   -125106 |   -125106 |   -125106 |   -125106 |   -125106 |   -125106 |   -125106 |     -5406 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        20 |        21 |        21 |        22 |        22 |        22 |        49 |
|                  jbird                   |        56 |        56 |        56 |        57 |        57 |        58 |        58 |        18 |
|                    Δ                     |        37 |        36 |        35 |        36 |        35 |        36 |        36 |       -31 |
|              Improvement %               |      -195 |      -180 |      -167 |      -171 |      -159 |      -164 |      -164 |       -31 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        20 |        21 |        21 |        22 |        22 |        22 |        49 |
|                  jbird                   |        56 |        56 |        56 |        57 |        57 |        58 |        58 |        18 |
|                    Δ                     |        37 |        36 |        35 |        36 |        35 |        36 |        36 |       -31 |
|              Improvement %               |      -195 |      -180 |      -167 |      -171 |      -159 |      -164 |      -164 |       -31 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        49 |        48 |        47 |        46 |        45 |        45 |        49 |
|                  jbird                   |        18 |        18 |        18 |        18 |        17 |        17 |        17 |        18 |
|                    Δ                     |       -34 |       -31 |       -30 |       -29 |       -29 |       -28 |       -28 |       -31 |
|              Improvement %               |       -65 |       -63 |       -62 |       -62 |       -63 |       -62 |       -62 |       -31 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        38 |        38 |        38 |        38 |        38 |        38 |        49 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |        18 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -31 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        49 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        18 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -31 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        49 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        18 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -31 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       257 |       257 |       257 |       257 |       257 |       257 |       257 |        49 |
|                  jbird                   |       604 |       604 |       604 |       604 |       604 |       604 |       604 |        18 |
|                    Δ                     |       347 |       347 |       347 |       347 |       347 |       347 |       347 |       -31 |
|              Improvement %               |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |       -31 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        49 |
|                  jbird                   |       102 |       102 |       102 |       102 |       102 |       102 |       102 |        18 |
|                    Δ                     |        73 |        73 |        73 |        73 |        73 |        73 |        73 |       -31 |
|              Improvement %               |      -252 |      -252 |      -252 |      -252 |      -252 |      -252 |      -252 |       -31 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       556 |       557 |       557 |       557 |       557 |       563 |       563 |        49 |
|                  jbird                   |      1573 |      1574 |      1574 |      1574 |      1574 |      1574 |      1574 |        18 |
|                    Δ                     |      1017 |      1017 |      1017 |      1017 |      1017 |      1011 |      1011 |       -31 |
|              Improvement %               |      -183 |      -183 |      -183 |      -183 |      -183 |      -180 |      -180 |       -31 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       257 |       257 |       257 |       257 |       257 |       257 |       257 |        49 |
|                  jbird                   |       604 |       604 |       604 |       604 |       604 |       604 |       604 |        18 |
|                    Δ                     |       347 |       347 |       347 |       347 |       347 |       347 |       347 |       -31 |
|              Improvement %               |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |       -31 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       170 |       182 |       186 |       189 |       194 |       211 |       260 |      5268 |
|                  jbird                   |      1128 |      1241 |      1270 |      1308 |      1355 |      1406 |      1455 |       781 |
|                    Δ                     |       958 |      1059 |      1084 |      1119 |      1161 |      1195 |      1195 |     -4487 |
|              Improvement %               |      -564 |      -582 |      -583 |      -592 |      -598 |      -566 |      -460 |     -4487 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       172 |       184 |       188 |       191 |       196 |       208 |       262 |      5268 |
|                  jbird                   |      1129 |      1242 |      1271 |      1308 |      1355 |      1405 |      1446 |       781 |
|                    Δ                     |       957 |      1058 |      1083 |      1117 |      1159 |      1197 |      1184 |     -4487 |
|              Improvement %               |      -556 |      -575 |      -576 |      -585 |      -591 |      -575 |      -452 |     -4487 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5882 |      5487 |      5391 |      5283 |      5171 |      4739 |      3850 |      5268 |
|                  jbird                   |       887 |       806 |       788 |       765 |       739 |       712 |       687 |       781 |
|                    Δ                     |     -4995 |     -4681 |     -4603 |     -4518 |     -4432 |     -4027 |     -3163 |     -4487 |
|              Improvement %               |       -85 |       -85 |       -85 |       -86 |       -86 |       -85 |       -82 |     -4487 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      5268 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       781 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     -4487 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |     -4487 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5268 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       781 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -4487 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -4487 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5268 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       781 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -4487 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -4487 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      5268 |
|                  jbird                   |     11434 |     11434 |     11434 |     11434 |     11434 |     11434 |     11434 |       781 |
|                    Δ                     |     10017 |     10017 |     10017 |     10017 |     10017 |     10017 |     10017 |     -4487 |
|              Improvement %               |      -707 |      -707 |      -707 |      -707 |      -707 |      -707 |      -707 |     -4487 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       426 |       426 |       426 |       426 |       426 |       426 |       426 |      5268 |
|                  jbird                   |      1697 |      1697 |      1697 |      1697 |      1697 |      1697 |      1697 |       781 |
|                    Δ                     |      1271 |      1271 |      1271 |      1271 |      1271 |      1271 |      1271 |     -4487 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |     -4487 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4734 |      4735 |      4735 |      4735 |      4735 |      4755 |      4994 |      5268 |
|                  jbird                   |     36971 |     36995 |     36995 |     36995 |     36995 |     37028 |     38894 |       781 |
|                    Δ                     |     32237 |     32260 |     32260 |     32260 |     32260 |     32273 |     33900 |     -4487 |
|              Improvement %               |      -681 |      -681 |      -681 |      -681 |      -681 |      -679 |      -679 |     -4487 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      1417 |      5268 |
|                  jbird                   |     11434 |     11434 |     11434 |     11434 |     11434 |     11434 |     11434 |       781 |
|                    Δ                     |     10017 |     10017 |     10017 |     10017 |     10017 |     10017 |     10017 |     -4487 |
|              Improvement %               |      -707 |      -707 |      -707 |      -707 |      -707 |      -707 |      -707 |     -4487 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       209 |       224 |       228 |       235 |       242 |       262 |       301 |      4286 |
|                  jbird                   |       710 |       778 |       796 |       820 |       847 |       884 |       945 |      1245 |
|                    Δ                     |       501 |       554 |       568 |       585 |       605 |       622 |       644 |     -3041 |
|              Improvement %               |      -240 |      -247 |      -249 |      -249 |      -250 |      -237 |      -214 |     -3041 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       211 |       226 |       230 |       237 |       244 |       260 |       295 |      4286 |
|                  jbird                   |       711 |       780 |       798 |       821 |       849 |       883 |       948 |      1245 |
|                    Δ                     |       500 |       554 |       568 |       584 |       605 |       623 |       653 |     -3041 |
|              Improvement %               |      -237 |      -245 |      -247 |      -246 |      -248 |      -240 |      -221 |     -3041 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4783 |      4463 |      4383 |      4263 |      4131 |      3819 |      3323 |      4286 |
|                  jbird                   |      1409 |      1286 |      1257 |      1220 |      1180 |      1132 |      1058 |      1245 |
|                    Δ                     |     -3374 |     -3177 |     -3126 |     -3043 |     -2951 |     -2687 |     -2265 |     -3041 |
|              Improvement %               |       -71 |       -71 |       -71 |       -71 |       -71 |       -70 |       -68 |     -3041 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      4286 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3041 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3041 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4286 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3041 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3041 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4286 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3041 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3041 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      4286 |
|                  jbird                   |      7724 |      7724 |      7724 |      7724 |      7724 |      7724 |      7724 |      1245 |
|                    Δ                     |      5568 |      5568 |      5568 |      5568 |      5568 |      5568 |      5568 |     -3041 |
|              Improvement %               |      -258 |      -258 |      -258 |      -258 |      -258 |      -258 |      -258 |     -3041 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       332 |       332 |       332 |       332 |       332 |       332 |       332 |      4286 |
|                  jbird                   |       978 |       978 |       978 |       978 |       978 |       978 |       978 |      1245 |
|                    Δ                     |       646 |       646 |       646 |       646 |       646 |       646 |       646 |     -3041 |
|              Improvement %               |      -195 |      -195 |      -195 |      -195 |      -195 |      -195 |      -195 |     -3041 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5559 |      5562 |      5562 |      5562 |      5562 |      5579 |      5939 |      4286 |
|                  jbird                   |     22591 |     22594 |     22594 |     22610 |     22610 |     22725 |     24182 |      1245 |
|                    Δ                     |     17032 |     17032 |     17032 |     17048 |     17048 |     17146 |     18243 |     -3041 |
|              Improvement %               |      -306 |      -306 |      -306 |      -307 |      -307 |      -307 |      -307 |     -3041 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      2156 |      4286 |
|                  jbird                   |      7724 |      7724 |      7724 |      7724 |      7724 |      7724 |      7724 |      1245 |
|                    Δ                     |      5568 |      5568 |      5568 |      5568 |      5568 |      5568 |      5568 |     -3041 |
|              Improvement %               |      -258 |      -258 |      -258 |      -258 |      -258 |      -258 |      -258 |     -3041 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        75 |        79 |        85 |        87 |       103 |       195 |     11887 |
|                  jbird                   |        47 |        49 |        51 |        52 |        53 |        66 |       132 |     18349 |
|                    Δ                     |       -26 |       -26 |       -28 |       -33 |       -34 |       -37 |       -63 |      6462 |
|              Improvement %               |        36 |        35 |        35 |        39 |        39 |        36 |        32 |      6462 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        77 |        80 |        87 |        88 |       102 |       197 |     11887 |
|                  jbird                   |        49 |        51 |        53 |        53 |        55 |        67 |       134 |     18349 |
|                    Δ                     |       -26 |       -26 |       -27 |       -34 |       -33 |       -35 |       -63 |      6462 |
|              Improvement %               |        35 |        34 |        34 |        39 |        38 |        34 |        32 |      6462 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        13 |        13 |        12 |        12 |        10 |         5 |     11887 |
|                  jbird                   |        21 |        20 |        20 |        19 |        19 |        15 |         8 |     18349 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         5 |         3 |      6462 |
|              Improvement %               |        50 |        54 |        54 |        58 |        58 |        50 |        60 |      6462 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     11887 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |     18349 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6462 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6462 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11887 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18349 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6462 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6462 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11887 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18349 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6462 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6462 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     11887 |
|                  jbird                   |       184 |       184 |       184 |       184 |       184 |       184 |       184 |     18349 |
|                    Δ                     |       171 |       171 |       171 |       171 |       171 |       171 |       171 |      6462 |
|              Improvement %               |     -1315 |     -1315 |     -1315 |     -1315 |     -1315 |     -1315 |     -1315 |      6462 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       288 |       288 |       288 |       288 |       288 |       288 |       288 |     11887 |
|                  jbird                   |       253 |       253 |       253 |       253 |       253 |       253 |       253 |     18349 |
|                    Δ                     |       -35 |       -35 |       -35 |       -35 |       -35 |       -35 |       -35 |      6462 |
|              Improvement %               |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      6462 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1042 |      1042 |      1042 |      1042 |      1042 |      1059 |      1119 |     11887 |
|                  jbird                   |      1396 |      1397 |      1397 |      1398 |      1398 |      1423 |      1472 |     18349 |
|                    Δ                     |       354 |       355 |       355 |       356 |       356 |       364 |       353 |      6462 |
|              Improvement %               |       -34 |       -34 |       -34 |       -34 |       -34 |       -34 |       -32 |      6462 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     11887 |
|                  jbird                   |       184 |       184 |       184 |       184 |       184 |       184 |       184 |     18349 |
|                    Δ                     |       171 |       171 |       171 |       171 |       171 |       171 |       171 |      6462 |
|              Improvement %               |     -1315 |     -1315 |     -1315 |     -1315 |     -1315 |     -1315 |     -1315 |      6462 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2428 |      2519 |      2572 |      2607 |      2646 |      2763 |      2820 |       389 |
|                  jbird                   |      2911 |      3045 |      3105 |      3154 |      3193 |      3312 |      3490 |       322 |
|                    Δ                     |       483 |       526 |       533 |       547 |       547 |       549 |       670 |       -67 |
|              Improvement %               |       -20 |       -21 |       -21 |       -21 |       -21 |       -20 |       -24 |       -67 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2430 |      2521 |      2572 |      2609 |      2644 |      2761 |      2822 |       389 |
|                  jbird                   |      2912 |      3047 |      3107 |      3154 |      3195 |      3308 |      3491 |       322 |
|                    Δ                     |       482 |       526 |       535 |       545 |       551 |       547 |       669 |       -67 |
|              Improvement %               |       -20 |       -21 |       -21 |       -21 |       -21 |       -20 |       -24 |       -67 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       412 |       397 |       389 |       384 |       378 |       362 |       355 |       389 |
|                  jbird                   |       344 |       328 |       322 |       317 |       313 |       302 |       287 |       322 |
|                    Δ                     |       -68 |       -69 |       -67 |       -67 |       -65 |       -60 |       -68 |       -67 |
|              Improvement %               |       -17 |       -17 |       -17 |       -17 |       -17 |       -17 |       -19 |       -67 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       389 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       322 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       -67 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -67 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       389 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       322 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -67 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -67 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       389 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       322 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -67 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -67 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |       389 |
|                  jbird                   |     12381 |     12382 |     12382 |     12382 |     12382 |     12382 |     12382 |       322 |
|                    Δ                     |      4220 |      4221 |      4221 |      4221 |      4221 |      4221 |      4221 |       -67 |
|              Improvement %               |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -67 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5066 |      5066 |      5066 |      5066 |      5066 |      5066 |      5066 |       389 |
|                  jbird                   |      4828 |      4845 |      4845 |      4845 |      4845 |      4845 |      4845 |       322 |
|                    Δ                     |      -238 |      -221 |      -221 |      -221 |      -221 |      -221 |      -221 |       -67 |
|              Improvement %               |         5 |         4 |         4 |         4 |         4 |         4 |         4 |       -67 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        58 |        58 |        58 |        58 |        59 |        59 |       389 |
|                  jbird                   |        66 |        66 |        66 |        66 |        66 |        68 |        68 |       322 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         9 |         9 |       -67 |
|              Improvement %               |       -14 |       -14 |       -14 |       -14 |       -14 |       -15 |       -15 |       -67 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |      8161 |       389 |
|                  jbird                   |     12381 |     12382 |     12382 |     12382 |     12382 |     12382 |     12382 |       322 |
|                    Δ                     |      4220 |      4221 |      4221 |      4221 |      4221 |      4221 |      4221 |       -67 |
|              Improvement %               |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -67 |

<p>
</details>

