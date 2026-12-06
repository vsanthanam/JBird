
## Comparing results between 'swiftyjson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.2.0: Wed Oct 28 21:51:24 PDT 2026; root:xnu-13432.41.4~62/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8608 |      8905 |      8946 |      9003 |      9069 |     10396 |     11993 |       112 |
|                  jbird                   |       885 |       911 |       930 |       956 |       996 |      1312 |      1527 |      1052 |
|                    Δ                     |     -7723 |     -7994 |     -8016 |     -8047 |     -8073 |     -9084 |    -10466 |       940 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        87 |        87 |       940 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8607 |      8913 |      8946 |      9003 |      9069 |     10396 |     11998 |       112 |
|                  jbird                   |       887 |       913 |       932 |       957 |       997 |      1315 |      1532 |      1052 |
|                    Δ                     |     -7720 |     -8000 |     -8014 |     -8046 |     -8072 |     -9081 |    -10466 |       940 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        87 |        87 |       940 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       116 |       112 |       112 |       111 |       110 |        96 |        83 |       112 |
|                  jbird                   |      1130 |      1097 |      1075 |      1046 |      1004 |       763 |       655 |      1052 |
|                    Δ                     |      1014 |       985 |       963 |       935 |       894 |       667 |       572 |       940 |
|              Improvement %               |       874 |       879 |       860 |       842 |       813 |       695 |       689 |       940 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        83 |       130 |       180 |       210 |       226 |       229 |       112 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1052 |
|                    Δ                     |        -1 |       -50 |       -97 |      -147 |      -177 |      -193 |      -196 |       940 |
|              Improvement %               |         3 |        60 |        75 |        82 |        84 |        85 |        86 |       940 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       112 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1052 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       940 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       940 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       112 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1052 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       940 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       940 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       256 |       256 |       256 |       256 |       256 |       261 |       262 |       112 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1052 |
|                    Δ                     |      -230 |      -230 |      -230 |      -230 |      -230 |      -235 |      -236 |       940 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       940 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       112 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1052 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       940 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       940 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8283 |      8667 |      8757 |      8897 |      9110 |      9437 |      9525 |       114 |
|                  jbird                   |       967 |       987 |      1001 |      1025 |      1055 |      1118 |      1146 |       985 |
|                    Δ                     |     -7316 |     -7680 |     -7756 |     -7872 |     -8055 |     -8319 |     -8379 |       871 |
|              Improvement %               |        88 |        89 |        89 |        88 |        88 |        88 |        88 |       871 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8289 |      8667 |      8757 |      8897 |      9110 |      9429 |      9533 |       114 |
|                  jbird                   |       969 |       989 |      1004 |      1024 |      1057 |      1123 |      1148 |       985 |
|                    Δ                     |     -7320 |     -7678 |     -7753 |     -7873 |     -8053 |     -8306 |     -8385 |       871 |
|              Improvement %               |        88 |        89 |        89 |        88 |        88 |        88 |        88 |       871 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       121 |       115 |       114 |       112 |       110 |       106 |       105 |       114 |
|                  jbird                   |      1034 |      1013 |       999 |       976 |       949 |       894 |       872 |       985 |
|                    Δ                     |       913 |       898 |       885 |       864 |       839 |       788 |       767 |       871 |
|              Improvement %               |       755 |       781 |       776 |       771 |       763 |       743 |       730 |       871 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        83 |       132 |       183 |       212 |       229 |       232 |       114 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |        -1 |       -50 |       -99 |      -150 |      -179 |      -196 |      -199 |       871 |
|              Improvement %               |         3 |        60 |        75 |        82 |        84 |        86 |        86 |       871 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       114 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       871 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       871 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       114 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       871 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       871 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       114 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       871 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       871 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       114 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       871 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       871 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       249 |       249 |       249 |       250 |       250 |       263 |       263 |       114 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |      -222 |      -222 |      -222 |      -223 |      -223 |      -236 |      -235 |       871 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       871 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       114 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       871 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       871 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2136 |      2220 |      2267 |      2322 |      2441 |      2683 |      2855 |       436 |
|                  jbird                   |       229 |       233 |       235 |       238 |       246 |       268 |       411 |      4127 |
|                    Δ                     |     -1907 |     -1987 |     -2032 |     -2084 |     -2195 |     -2415 |     -2444 |      3691 |
|              Improvement %               |        89 |        90 |        90 |        90 |        90 |        90 |        86 |      3691 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2138 |      2218 |      2265 |      2322 |      2441 |      2679 |      2847 |       436 |
|                  jbird                   |       230 |       235 |       237 |       240 |       248 |       265 |       413 |      4127 |
|                    Δ                     |     -1908 |     -1983 |     -2028 |     -2082 |     -2193 |     -2414 |     -2434 |      3691 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        90 |        85 |      3691 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       468 |       451 |       441 |       431 |       410 |       373 |       350 |       436 |
|                  jbird                   |      4372 |      4291 |      4259 |      4199 |      4071 |      3735 |      2434 |      4127 |
|                    Δ                     |      3904 |      3840 |      3818 |      3768 |      3661 |      3362 |      2084 |      3691 |
|              Improvement %               |       834 |       851 |       866 |       874 |       893 |       901 |       595 |      3691 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       127 |       176 |       205 |       222 |       224 |       436 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4127 |
|                    Δ                     |         0 |       -47 |       -96 |      -145 |      -174 |      -191 |      -193 |      3691 |
|              Improvement %               |         0 |        60 |        76 |        82 |        85 |        86 |        86 |      3691 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       436 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3691 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3691 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       436 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3691 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3691 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       436 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3691 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3691 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       436 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4127 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3691 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3691 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     64073 |     64127 |     64160 |     64193 |     64225 |     67562 |     67562 |       436 |
|                  jbird                   |      6443 |      6443 |      6447 |      6447 |      6455 |      6500 |      6627 |      4127 |
|                    Δ                     |    -57630 |    -57684 |    -57713 |    -57746 |    -57770 |    -61062 |    -60935 |      3691 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3691 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       436 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3691 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3691 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2168 |      2204 |      2232 |      2372 |      2431 |      2488 |      2625 |       438 |
|                  jbird                   |       245 |       252 |       255 |       261 |       268 |       287 |       312 |      3828 |
|                    Δ                     |     -1923 |     -1952 |     -1977 |     -2111 |     -2163 |     -2201 |     -2313 |      3390 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |      3390 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2170 |      2206 |      2232 |      2372 |      2433 |      2488 |      2627 |       438 |
|                  jbird                   |       247 |       254 |       257 |       263 |       270 |       285 |       315 |      3828 |
|                    Δ                     |     -1923 |     -1952 |     -1975 |     -2109 |     -2163 |     -2203 |     -2312 |      3390 |
|              Improvement %               |        89 |        88 |        88 |        89 |        89 |        89 |        88 |      3390 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       461 |       454 |       448 |       422 |       412 |       402 |       381 |       438 |
|                  jbird                   |      4077 |      3965 |      3921 |      3833 |      3741 |      3481 |      3207 |      3828 |
|                    Δ                     |      3616 |      3511 |      3473 |      3411 |      3329 |      3079 |      2826 |      3390 |
|              Improvement %               |       784 |       773 |       775 |       808 |       808 |       766 |       742 |      3390 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        79 |       127 |       175 |       206 |       223 |       225 |       438 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3828 |
|                    Δ                     |         0 |       -48 |       -96 |      -144 |      -175 |      -192 |      -194 |      3390 |
|              Improvement %               |         0 |        61 |        76 |        82 |        85 |        86 |        86 |      3390 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       438 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3390 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3390 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       438 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3390 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3390 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       438 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3390 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3390 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       438 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3828 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3390 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3390 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     63372 |     63439 |     63472 |     63504 |     63570 |     66814 |     66900 |       438 |
|                  jbird                   |      6756 |      6758 |      6758 |      6762 |      6775 |      6820 |      6939 |      3828 |
|                    Δ                     |    -56616 |    -56681 |    -56714 |    -56742 |    -56795 |    -59994 |    -59961 |      3390 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      3390 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       438 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3390 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3390 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4279 |      4391 |      4456 |      4526 |      4579 |      5194 |      5303 |       223 |
|                  jbird                   |       451 |       462 |       469 |       478 |       493 |       521 |       584 |      2097 |
|                    Δ                     |     -3828 |     -3929 |     -3987 |     -4048 |     -4086 |     -4673 |     -4719 |      1874 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      1874 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4286 |      4391 |      4456 |      4522 |      4583 |      5210 |      5313 |       223 |
|                  jbird                   |       453 |       464 |       471 |       481 |       493 |       522 |       581 |      2097 |
|                    Δ                     |     -3833 |     -3927 |     -3985 |     -4041 |     -4090 |     -4688 |     -4732 |      1874 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      1874 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       234 |       228 |       225 |       221 |       218 |       193 |       189 |       223 |
|                  jbird                   |      2215 |      2165 |      2133 |      2091 |      2029 |      1919 |      1711 |      2097 |
|                    Δ                     |      1981 |      1937 |      1908 |      1870 |      1811 |      1726 |      1522 |      1874 |
|              Improvement %               |       847 |       850 |       848 |       846 |       831 |       894 |       805 |      1874 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        81 |       130 |       180 |       208 |       226 |       226 |       223 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2097 |
|                    Δ                     |         0 |       -49 |       -98 |      -148 |      -176 |      -194 |      -194 |      1874 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |      1874 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       223 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1874 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1874 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       223 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2097 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1874 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1874 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       126 |       126 |       126 |       126 |       133 |       133 |       223 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2097 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -120 |      -120 |      1874 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1874 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       223 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1874 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1874 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4439 |      4538 |      4612 |      4710 |      4891 |      5231 |      5594 |       215 |
|                  jbird                   |       490 |       503 |       509 |       519 |       538 |       573 |       686 |      1930 |
|                    Δ                     |     -3949 |     -4035 |     -4103 |     -4191 |     -4353 |     -4658 |     -4908 |      1715 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      1715 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4440 |      4534 |      4612 |      4706 |      4895 |      5235 |      5596 |       215 |
|                  jbird                   |       492 |       505 |       511 |       521 |       538 |       575 |       688 |      1930 |
|                    Δ                     |     -3948 |     -4029 |     -4101 |     -4185 |     -4357 |     -4660 |     -4908 |      1715 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      1715 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       225 |       220 |       217 |       212 |       204 |       191 |       179 |       215 |
|                  jbird                   |      2039 |      1989 |      1964 |      1928 |      1859 |      1745 |      1458 |      1930 |
|                    Δ                     |      1814 |      1769 |      1747 |      1716 |      1655 |      1554 |      1279 |      1715 |
|              Improvement %               |       806 |       804 |       805 |       809 |       811 |       814 |       715 |      1715 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        80 |       125 |       173 |       202 |       218 |       221 |       215 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1930 |
|                    Δ                     |         0 |       -48 |       -93 |      -141 |      -170 |      -186 |      -189 |      1715 |
|              Improvement %               |         0 |        60 |        74 |        82 |        84 |        85 |        86 |      1715 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       215 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1715 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       215 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1715 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       215 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1715 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1715 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       215 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1930 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1715 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1715 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       128 |       128 |       128 |       128 |       129 |       135 |       135 |       215 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1930 |
|                    Δ                     |      -115 |      -115 |      -115 |      -115 |      -115 |      -121 |      -121 |      1715 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        90 |        90 |      1715 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       215 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1715 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1715 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44116 |     44597 |     45023 |     45842 |     46170 |     47679 |     47679 |        23 |
|                  jbird                   |      4509 |      4657 |      4702 |      4760 |      4854 |      5001 |      5598 |       212 |
|                    Δ                     |    -39607 |    -39940 |    -40321 |    -41082 |    -41316 |    -42678 |    -42081 |       189 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        90 |        88 |       189 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44099 |     44597 |     44990 |     45810 |     46170 |     47628 |     47628 |        23 |
|                  jbird                   |      4510 |      4657 |      4702 |      4764 |      4850 |      5009 |      5590 |       212 |
|                    Δ                     |    -39589 |    -39940 |    -40288 |    -41046 |    -41320 |    -42619 |    -42038 |       189 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        89 |        88 |       189 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        22 |        22 |        22 |        22 |        21 |        21 |        23 |
|                  jbird                   |       222 |       215 |       213 |       210 |       206 |       200 |       179 |       212 |
|                    Δ                     |       199 |       193 |       191 |       188 |       184 |       179 |       158 |       189 |
|              Improvement %               |       865 |       877 |       868 |       855 |       836 |       852 |       752 |       189 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |       -13 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       189 |
|              Improvement %               |        23 |        55 |        71 |        78 |        81 |        82 |        82 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       189 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       189 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       189 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       189 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1253 |      1254 |      1254 |      1255 |      1255 |      1256 |      1256 |        23 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       212 |
|                    Δ                     |     -1125 |     -1126 |     -1126 |     -1127 |     -1127 |     -1127 |     -1126 |       189 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       189 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       189 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       189 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44069 |     44663 |     45351 |     45613 |     45974 |     46378 |     46378 |        23 |
|                  jbird                   |      4885 |      4997 |      5054 |      5112 |      5235 |      5415 |      5491 |       197 |
|                    Δ                     |    -39184 |    -39666 |    -40297 |    -40501 |    -40739 |    -40963 |    -40887 |       174 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       174 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44065 |     44630 |     45351 |     45613 |     45941 |     46367 |     46367 |        23 |
|                  jbird                   |      4892 |      4993 |      5054 |      5112 |      5235 |      5427 |      5494 |       197 |
|                    Δ                     |    -39173 |    -39637 |    -40297 |    -40501 |    -40706 |    -40940 |    -40873 |       174 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       174 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        22 |        22 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       205 |       200 |       198 |       196 |       191 |       185 |       182 |       197 |
|                    Δ                     |       182 |       178 |       176 |       174 |       169 |       163 |       160 |       174 |
|              Improvement %               |       791 |       809 |       800 |       791 |       768 |       741 |       727 |       174 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       197 |
|                    Δ                     |       -13 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       174 |
|              Improvement %               |        23 |        55 |        71 |        78 |        81 |        82 |        82 |       174 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       174 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       174 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       197 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       174 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       174 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       197 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       174 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       174 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1257 |      1257 |      1258 |      1258 |      1259 |      1259 |      1259 |        23 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       197 |
|                    Δ                     |     -1122 |     -1122 |     -1123 |     -1123 |     -1124 |     -1123 |     -1123 |       174 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       174 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       197 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       174 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       174 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       527 |       545 |       561 |       584 |       612 |       883 |      2924 |      1725 |
|                  jbird                   |        59 |        60 |        61 |        61 |        65 |        79 |       632 |     15303 |
|                    Δ                     |      -468 |      -485 |      -500 |      -523 |      -547 |      -804 |     -2292 |     13578 |
|              Improvement %               |        89 |        89 |        89 |        90 |        89 |        91 |        78 |     13578 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       529 |       547 |       562 |       585 |       613 |       824 |      1009 |      1725 |
|                  jbird                   |        61 |        62 |        62 |        63 |        67 |        79 |       178 |     15303 |
|                    Δ                     |      -468 |      -485 |      -500 |      -522 |      -546 |      -745 |      -831 |     13578 |
|              Improvement %               |        88 |        89 |        89 |        89 |        89 |        90 |        82 |     13578 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1897 |      1834 |      1785 |      1713 |      1636 |      1132 |       342 |      1725 |
|                  jbird                   |     16997 |     16639 |     16511 |     16311 |     15431 |     12607 |      1582 |     15303 |
|                    Δ                     |     15100 |     14805 |     14726 |     14598 |     13795 |     11475 |      1240 |     13578 |
|              Improvement %               |       796 |       807 |       825 |       852 |       843 |      1014 |       363 |     13578 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        81 |       130 |       182 |       211 |       228 |       230 |      1725 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15303 |
|                    Δ                     |        -1 |       -50 |       -99 |      -151 |      -180 |      -197 |      -199 |     13578 |
|              Improvement %               |         3 |        62 |        76 |        83 |        85 |        86 |        87 |     13578 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1725 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13578 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13578 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1725 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13578 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13578 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1725 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13578 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13578 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1725 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15303 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13578 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13578 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15654 |     15704 |     15712 |     15729 |     15761 |     16564 |     16620 |      1725 |
|                  jbird                   |      1633 |      1634 |      1634 |      1635 |      1635 |      1653 |      1699 |     15303 |
|                    Δ                     |    -14021 |    -14070 |    -14078 |    -14094 |    -14126 |    -14911 |    -14921 |     13578 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     13578 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1725 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13578 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13578 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       521 |       536 |       543 |       553 |       570 |       617 |       729 |      1813 |
|                  jbird                   |        63 |        64 |        65 |        66 |        70 |        84 |       169 |     14317 |
|                    Δ                     |      -458 |      -472 |      -478 |      -487 |      -500 |      -533 |      -560 |     12504 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        86 |        77 |     12504 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       522 |       538 |       544 |       555 |       570 |       618 |       731 |      1813 |
|                  jbird                   |        64 |        66 |        67 |        68 |        72 |        85 |       171 |     14317 |
|                    Δ                     |      -458 |      -472 |      -477 |      -487 |      -498 |      -533 |      -560 |     12504 |
|              Improvement %               |        88 |        88 |        88 |        88 |        87 |        86 |        77 |     12504 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1920 |      1867 |      1843 |      1808 |      1754 |      1621 |      1371 |      1813 |
|                  jbird                   |     15958 |     15527 |     15407 |     15143 |     14255 |     11863 |      5917 |     14317 |
|                    Δ                     |     14038 |     13660 |     13564 |     13335 |     12501 |     10242 |      4546 |     12504 |
|              Improvement %               |       731 |       732 |       736 |       738 |       713 |       632 |       332 |     12504 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        82 |       135 |       190 |       219 |       238 |       241 |      1813 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14317 |
|                    Δ                     |        -1 |       -51 |      -104 |      -159 |      -188 |      -207 |      -210 |     12504 |
|              Improvement %               |         3 |        62 |        77 |        84 |        86 |        87 |        87 |     12504 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1813 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12504 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12504 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1813 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12504 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12504 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1813 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12504 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12504 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1813 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14317 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12504 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12504 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15703 |     15753 |     15761 |     15778 |     15802 |     16605 |     16646 |      1813 |
|                  jbird                   |      1710 |      1712 |      1712 |      1713 |      1715 |      1731 |      1763 |     14317 |
|                    Δ                     |    -13993 |    -14041 |    -14049 |    -14065 |    -14087 |    -14874 |    -14883 |     12504 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |     12504 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1813 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12504 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12504 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2333 |      2509 |      2570 |      2636 |      2693 |      2929 |      3126 |       388 |
|                  jbird                   |        62 |        70 |        71 |        75 |        78 |        92 |       134 |     13152 |
|                    Δ                     |     -2271 |     -2439 |     -2499 |     -2561 |     -2615 |     -2837 |     -2992 |     12764 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     12764 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2335 |      2511 |      2574 |      2638 |      2693 |      2931 |      3129 |       388 |
|                  jbird                   |        64 |        72 |        73 |        77 |        80 |        91 |       137 |     13152 |
|                    Δ                     |     -2271 |     -2439 |     -2501 |     -2561 |     -2613 |     -2840 |     -2992 |     12764 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     12764 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       429 |       399 |       389 |       379 |       372 |       342 |       320 |       388 |
|                  jbird                   |     16129 |     14271 |     14135 |     13367 |     12775 |     10879 |      7470 |     13152 |
|                    Δ                     |     15700 |     13872 |     13746 |     12988 |     12403 |     10537 |      7150 |     12764 |
|              Improvement %               |      3660 |      3477 |      3534 |      3427 |      3334 |      3081 |      2234 |     12764 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        39 |        47 |        55 |        60 |        63 |        63 |       388 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13152 |
|                    Δ                     |         0 |        -8 |       -16 |       -24 |       -29 |       -32 |       -32 |     12764 |
|              Improvement %               |         0 |        21 |        34 |        44 |        48 |        51 |        51 |     12764 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       388 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     12764 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12764 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       388 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     12764 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12764 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       388 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     12764 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     12764 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       388 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13152 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     12764 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     12764 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     78127 |     78184 |     78184 |     78250 |     78250 |     83100 |     83289 |       388 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2236 |     13152 |
|                    Δ                     |    -76172 |    -76229 |    -76229 |    -76295 |    -76295 |    -81129 |    -81053 |     12764 |
|              Improvement %               |        97 |        97 |        97 |        98 |        98 |        98 |        97 |     12764 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       388 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     12764 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12764 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     52922 |     53445 |     54034 |     54297 |     55214 |     55852 |     55852 |        19 |
|                  jbird                   |      3270 |      3371 |      3412 |      3459 |      3535 |      3828 |      3943 |       291 |
|                    Δ                     |    -49652 |    -50074 |    -50622 |    -50838 |    -51679 |    -52024 |    -51909 |       272 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       272 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     52904 |     53412 |     54034 |     54297 |     55214 |     55837 |     55837 |        19 |
|                  jbird                   |      3272 |      3373 |      3412 |      3457 |      3533 |      3836 |      3936 |       291 |
|                    Δ                     |    -49632 |    -50039 |    -50622 |    -50840 |    -51681 |    -52001 |    -51901 |       272 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       272 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        19 |        19 |        19 |        18 |        18 |        18 |        18 |        19 |
|                  jbird                   |       306 |       297 |       293 |       289 |       283 |       261 |       254 |       291 |
|                    Δ                     |       287 |       278 |       274 |       271 |       265 |       243 |       236 |       272 |
|              Improvement %               |      1511 |      1463 |      1442 |      1506 |      1472 |      1350 |      1311 |       272 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        91 |       134 |       177 |       202 |       211 |       211 |        19 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |       -20 |       -53 |       -96 |      -139 |      -164 |      -173 |      -173 |       272 |
|              Improvement %               |        36 |        58 |        72 |        79 |        81 |        82 |        82 |       272 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        19 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        19 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        19 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       272 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       272 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        19 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       272 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       272 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1660 |      1660 |      1661 |      1661 |      1661 |      1663 |      1663 |        19 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |     -1544 |     -1544 |     -1545 |     -1544 |     -1544 |     -1546 |     -1546 |       272 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       272 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        19 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       272 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       272 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       132 |       135 |       136 |       139 |       144 |       162 |       226 |      7068 |
|                  jbird                   |        20 |        20 |        20 |        21 |        21 |        28 |        53 |     41218 |
|                    Δ                     |      -112 |      -115 |      -116 |      -118 |      -123 |      -134 |      -173 |     34150 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        83 |        77 |     34150 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       134 |       137 |       138 |       140 |       146 |       161 |       228 |      7068 |
|                  jbird                   |        22 |        22 |        22 |        22 |        23 |        30 |        55 |     41218 |
|                    Δ                     |      -112 |      -115 |      -116 |      -118 |      -123 |      -131 |      -173 |     34150 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        81 |        76 |     34150 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7557 |      7419 |      7355 |      7219 |      6963 |      6187 |      4418 |      7068 |
|                  jbird                   |     50000 |     49087 |     48895 |     48607 |     47455 |     35999 |     18809 |     41218 |
|                    Δ                     |     42443 |     41668 |     41540 |     41388 |     40492 |     29812 |     14391 |     34150 |
|              Improvement %               |       562 |       562 |       565 |       573 |       582 |       482 |       326 |     34150 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        43 |        56 |        69 |        77 |        82 |        82 |      7068 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     41218 |
|                    Δ                     |         0 |       -12 |       -25 |       -38 |       -46 |       -51 |       -51 |     34150 |
|              Improvement %               |         0 |        28 |        45 |        55 |        60 |        62 |        62 |     34150 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      7068 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     34150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     34150 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      7068 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     34150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     34150 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      7068 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     34150 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     34150 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      7068 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     41218 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     34150 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     34150 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3001 |      3002 |      3006 |      3011 |      3011 |      3129 |      3182 |      7068 |
|                  jbird                   |       556 |       557 |       557 |       557 |       557 |       567 |       593 |     41218 |
|                    Δ                     |     -2445 |     -2445 |     -2449 |     -2454 |     -2454 |     -2562 |     -2589 |     34150 |
|              Improvement %               |        81 |        81 |        81 |        82 |        82 |        82 |        81 |     34150 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      7068 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     34150 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     34150 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1566 |      1618 |      1644 |      1677 |      1709 |      1863 |      1935 |       603 |
|                  jbird                   |        54 |        56 |        57 |        58 |        60 |        73 |       184 |     16251 |
|                    Δ                     |     -1512 |     -1562 |     -1587 |     -1619 |     -1649 |     -1790 |     -1751 |     15648 |
|              Improvement %               |        97 |        97 |        97 |        97 |        96 |        96 |        90 |     15648 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1567 |      1620 |      1645 |      1677 |      1711 |      1864 |      1928 |       603 |
|                  jbird                   |        56 |        58 |        59 |        60 |        62 |        74 |       178 |     16251 |
|                    Δ                     |     -1511 |     -1562 |     -1586 |     -1617 |     -1649 |     -1790 |     -1750 |     15648 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        91 |     15648 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       639 |       618 |       608 |       596 |       585 |       537 |       517 |       603 |
|                  jbird                   |     18519 |     17791 |     17439 |     17151 |     16735 |     13679 |      5436 |     16251 |
|                    Δ                     |     17880 |     17173 |     16831 |     16555 |     16150 |     13142 |      4919 |     15648 |
|              Improvement %               |      2798 |      2779 |      2768 |      2778 |      2761 |      2447 |       951 |     15648 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        44 |        57 |        70 |        78 |        83 |        83 |       603 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16251 |
|                    Δ                     |         0 |       -13 |       -26 |       -39 |       -47 |       -52 |       -52 |     15648 |
|              Improvement %               |         0 |        30 |        46 |        56 |        60 |        63 |        63 |     15648 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       603 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     15648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15648 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       603 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     15648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15648 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       603 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     15648 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     15648 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       603 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16251 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     15648 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     15648 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     48401 |     48431 |     48431 |     48464 |     48497 |     51380 |     51539 |       603 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1777 |     16251 |
|                    Δ                     |    -46839 |    -46868 |    -46868 |    -46901 |    -46934 |    -49802 |    -49762 |     15648 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     15648 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       603 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     15648 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     15648 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1060 |      1100 |      1115 |      1139 |      1166 |      1269 |      1378 |       887 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        46 |        94 |     26856 |
|                    Δ                     |     -1028 |     -1067 |     -1082 |     -1105 |     -1131 |     -1223 |     -1284 |     25969 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25969 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1061 |      1102 |      1117 |      1141 |      1166 |      1271 |      1380 |       887 |
|                  jbird                   |        34 |        35 |        35 |        35 |        37 |        48 |        98 |     26856 |
|                    Δ                     |     -1027 |     -1067 |     -1082 |     -1106 |     -1129 |     -1223 |     -1282 |     25969 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25969 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       944 |       909 |       897 |       878 |       858 |       788 |       726 |       887 |
|                  jbird                   |     31579 |     30431 |     30191 |     29855 |     28335 |     21983 |     10619 |     26856 |
|                    Δ                     |     30635 |     29522 |     29294 |     28977 |     27477 |     21195 |      9893 |     25969 |
|              Improvement %               |      3245 |      3248 |      3266 |      3300 |      3202 |      2690 |      1363 |     25969 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        58 |        86 |       114 |       131 |       142 |       144 |       887 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26856 |
|                    Δ                     |         0 |       -27 |       -55 |       -83 |      -100 |      -111 |      -113 |     25969 |
|              Improvement %               |         0 |        47 |        64 |        73 |        76 |        78 |        78 |     25969 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       887 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     25969 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25969 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       887 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     25969 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25969 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       887 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     25969 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     25969 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       887 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26856 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     25969 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     25969 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     31507 |     31523 |     31539 |     31556 |     31588 |     33325 |     33535 |       887 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1017 |     26856 |
|                    Δ                     |    -30560 |    -30576 |    -30592 |    -30609 |    -30641 |    -32372 |    -32518 |     25969 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     25969 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       887 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     25969 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     25969 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88375 |     91455 |     92927 |     95423 |     99967 |    117247 |    190125 |     10212 |
|                  jbird                   |      7459 |      7667 |      7751 |      7795 |      7959 |     10423 |     42375 |     88576 |
|                    Δ                     |    -80916 |    -83788 |    -85176 |    -87628 |    -92008 |   -106824 |   -147750 |     78364 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        91 |        78 |     78364 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     90041 |     93119 |     94591 |     97087 |    101887 |    116927 |    191708 |     10212 |
|                  jbird                   |      9166 |      9423 |      9503 |      9583 |      9751 |     13007 |     44333 |     88576 |
|                    Δ                     |    -80875 |    -83696 |    -85088 |    -87504 |    -92136 |   -103920 |   -147375 |     78364 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        77 |     78364 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        11 |        10 |        10 |         9 |         5 |     10212 |
|                  jbird                   |       134 |       130 |       129 |       128 |       126 |        96 |        24 |     88576 |
|                    Δ                     |       123 |       119 |       118 |       118 |       116 |        87 |        19 |     78364 |
|              Improvement %               |      1118 |      1082 |      1073 |      1180 |      1160 |       967 |       380 |     78364 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       194 |       360 |       526 |       624 |       683 |       691 |     10212 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     88576 |
|                    Δ                     |         0 |      -163 |      -329 |      -495 |      -593 |      -652 |      -660 |     78364 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        96 |     78364 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     10212 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     78364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78364 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |     10212 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     78364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78364 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |     10212 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     78364 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     78364 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |     10212 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     88576 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     78364 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     78364 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2503 |      2521 |      2529 |      2537 |      2552 |      2644 |      2727 |     10212 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       230 |     88576 |
|                    Δ                     |     -2298 |     -2316 |     -2324 |     -2332 |     -2347 |     -2434 |     -2497 |     78364 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |     78364 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     10212 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     78364 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     78364 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7804 |      7922 |      7975 |      8069 |      8192 |      8946 |      9068 |       125 |
|                  jbird                   |       624 |       633 |       642 |       656 |       674 |       733 |       830 |      1533 |
|                    Δ                     |     -7180 |     -7289 |     -7333 |     -7413 |     -7518 |     -8213 |     -8238 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1408 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7811 |      7922 |      7975 |      8069 |      8192 |      8954 |      9075 |       125 |
|                  jbird                   |       626 |       635 |       644 |       657 |       675 |       734 |       834 |      1533 |
|                    Δ                     |     -7185 |     -7287 |     -7331 |     -7412 |     -7517 |     -8220 |     -8241 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1408 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       128 |       126 |       125 |       124 |       122 |       112 |       110 |       125 |
|                  jbird                   |      1603 |      1580 |      1558 |      1524 |      1483 |      1365 |      1205 |      1533 |
|                    Δ                     |      1475 |      1454 |      1433 |      1400 |      1361 |      1253 |      1095 |      1408 |
|              Improvement %               |      1152 |      1154 |      1146 |      1129 |      1116 |      1119 |       995 |      1408 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        60 |        85 |       110 |       126 |       136 |       136 |       125 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |        -1 |       -28 |       -53 |       -77 |       -93 |      -103 |      -103 |      1408 |
|              Improvement %               |         3 |        47 |        62 |        70 |        74 |        76 |        76 |      1408 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       125 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       125 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       125 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1408 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1408 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       125 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1408 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1408 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       196 |       197 |       197 |       197 |       197 |       206 |       206 |       125 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |      -180 |      -181 |      -181 |      -181 |      -181 |      -189 |      -189 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1408 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       125 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1408 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1408 |

<p>
</details>

