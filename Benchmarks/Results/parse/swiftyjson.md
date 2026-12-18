
## Comparing results between 'swiftyjson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8528 |      8651 |      8757 |      8880 |      9011 |      9519 |      9783 |       114 |
|                  jbird                   |       893 |       916 |       931 |       952 |       971 |      1257 |      1452 |      1054 |
|                    Δ                     |     -7635 |     -7735 |     -7826 |     -7928 |     -8040 |     -8262 |     -8331 |       940 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        87 |        85 |       940 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8530 |      8651 |      8757 |      8880 |      9011 |      9527 |      9788 |       114 |
|                  jbird                   |       895 |       919 |       932 |       953 |       970 |      1261 |      1457 |      1054 |
|                    Δ                     |     -7635 |     -7732 |     -7825 |     -7927 |     -8041 |     -8266 |     -8331 |       940 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        87 |        85 |       940 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       117 |       116 |       114 |       113 |       111 |       105 |       102 |       114 |
|                  jbird                   |      1120 |      1091 |      1075 |      1051 |      1031 |       795 |       689 |      1054 |
|                    Δ                     |      1003 |       975 |       961 |       938 |       920 |       690 |       587 |       940 |
|              Improvement %               |       857 |       841 |       843 |       830 |       829 |       657 |       575 |       940 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        84 |       134 |       185 |       213 |       232 |       232 |       114 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1054 |
|                    Δ                     |         0 |       -50 |      -100 |      -151 |      -179 |      -198 |      -198 |       940 |
|              Improvement %               |         0 |        60 |        75 |        82 |        84 |        85 |        85 |       940 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       114 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       114 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       114 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1054 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       940 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       940 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       114 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1054 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       940 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       940 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       250 |       250 |       250 |       250 |       250 |       257 |       263 |       114 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1054 |
|                    Δ                     |      -224 |      -224 |      -224 |      -224 |      -224 |      -231 |      -237 |       940 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       940 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       114 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1054 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       940 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       940 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8852 |      9069 |      9142 |      9232 |      9339 |     10019 |     10041 |       109 |
|                  jbird                   |       972 |      1000 |      1015 |      1033 |      1049 |      1079 |      7255 |       973 |
|                    Δ                     |     -7880 |     -8069 |     -8127 |     -8199 |     -8290 |     -8940 |     -2786 |       864 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        28 |       864 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8859 |      9069 |      9142 |      9232 |      9331 |     10019 |     10036 |       109 |
|                  jbird                   |       973 |      1002 |      1017 |      1034 |      1049 |      1074 |      1259 |       973 |
|                    Δ                     |     -7886 |     -8067 |     -8125 |     -8198 |     -8282 |     -8945 |     -8777 |       864 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        87 |       864 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       113 |       110 |       109 |       108 |       107 |       100 |       100 |       109 |
|                  jbird                   |      1029 |      1000 |       985 |       968 |       954 |       927 |       138 |       973 |
|                    Δ                     |       916 |       890 |       876 |       860 |       847 |       827 |        38 |       864 |
|              Improvement %               |       811 |       809 |       804 |       796 |       792 |       827 |        38 |       864 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        84 |       129 |       178 |       206 |       223 |       225 |       109 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       973 |
|                    Δ                     |        -1 |       -50 |       -95 |      -144 |      -172 |      -189 |      -191 |       864 |
|              Improvement %               |         3 |        60 |        74 |        81 |        83 |        85 |        85 |       864 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       864 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       864 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       864 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       864 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       109 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       973 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       864 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       864 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       109 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       973 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       864 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       864 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       251 |       251 |       251 |       251 |       251 |       265 |       265 |       109 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       973 |
|                    Δ                     |      -224 |      -224 |      -224 |      -224 |      -224 |      -238 |      -237 |       864 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       864 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       109 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       973 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       864 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       864 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2063 |      2198 |      2261 |      2298 |      2367 |      2595 |      2622 |       442 |
|                  jbird                   |       226 |       233 |       239 |       289 |       306 |       327 |      6184 |      3831 |
|                    Δ                     |     -1837 |     -1965 |     -2022 |     -2009 |     -2061 |     -2268 |      3562 |      3389 |
|              Improvement %               |        89 |        89 |        89 |        87 |        87 |        87 |      -136 |      3389 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2071 |      2195 |      2263 |      2302 |      2370 |      2599 |      2630 |       442 |
|                  jbird                   |       228 |       235 |       241 |       291 |       308 |       328 |       369 |      3831 |
|                    Δ                     |     -1843 |     -1960 |     -2022 |     -2011 |     -2062 |     -2271 |     -2261 |      3389 |
|              Improvement %               |        89 |        89 |        89 |        87 |        87 |        87 |        86 |      3389 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       485 |       455 |       442 |       435 |       423 |       385 |       381 |       442 |
|                  jbird                   |      4426 |      4287 |      4191 |      3465 |      3269 |      3055 |       162 |      3831 |
|                    Δ                     |      3941 |      3832 |      3749 |      3030 |      2846 |      2670 |      -219 |      3389 |
|              Improvement %               |       813 |       842 |       848 |       697 |       673 |       694 |       -57 |      3389 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        80 |       128 |       178 |       207 |       225 |       227 |       442 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3831 |
|                    Δ                     |         0 |       -48 |       -96 |      -146 |      -175 |      -193 |      -195 |      3389 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |      3389 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       442 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3389 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3389 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       442 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3389 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3389 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       442 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3389 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3389 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       442 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3831 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3389 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3389 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61531 |     61604 |     61604 |     61637 |     61669 |     65012 |     65036 |       442 |
|                  jbird                   |      6438 |      6439 |      6443 |      6443 |      6451 |      6496 |      6621 |      3831 |
|                    Δ                     |    -55093 |    -55165 |    -55161 |    -55194 |    -55218 |    -58516 |    -58415 |      3389 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3389 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       442 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3389 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3389 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2049 |      2152 |      2204 |      2241 |      2269 |      2404 |      2475 |       454 |
|                  jbird                   |       247 |       256 |       260 |       266 |       273 |       300 |       333 |      3753 |
|                    Δ                     |     -1802 |     -1896 |     -1944 |     -1975 |     -1996 |     -2104 |     -2142 |      3299 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |      3299 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2050 |      2154 |      2204 |      2241 |      2269 |      2396 |      2479 |       454 |
|                  jbird                   |       248 |       258 |       262 |       268 |       275 |       300 |       327 |      3753 |
|                    Δ                     |     -1802 |     -1896 |     -1942 |     -1973 |     -1994 |     -2096 |     -2152 |      3299 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        87 |      3299 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       488 |       465 |       454 |       447 |       441 |       416 |       404 |       454 |
|                  jbird                   |      4055 |      3909 |      3841 |      3763 |      3669 |      3339 |      3002 |      3753 |
|                    Δ                     |      3567 |      3444 |      3387 |      3316 |      3228 |      2923 |      2598 |      3299 |
|              Improvement %               |       731 |       741 |       746 |       742 |       732 |       703 |       643 |      3299 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        83 |       131 |       182 |       211 |       229 |       231 |       454 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3753 |
|                    Δ                     |         0 |       -51 |       -99 |      -150 |      -179 |      -197 |      -199 |      3299 |
|              Improvement %               |         0 |        61 |        76 |        82 |        85 |        86 |        86 |      3299 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       454 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3299 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3299 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       454 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3299 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3299 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       454 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3299 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3299 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       454 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3753 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3299 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3299 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61504 |     61571 |     61604 |     61604 |     61669 |     64946 |     65003 |       454 |
|                  jbird                   |      6747 |      6750 |      6754 |      6754 |      6767 |      6812 |      6934 |      3753 |
|                    Δ                     |    -54757 |    -54821 |    -54850 |    -54850 |    -54902 |    -58134 |    -58069 |      3299 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      3299 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       454 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3299 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3299 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4347 |      4510 |      4575 |      4653 |      4743 |      5128 |      5262 |       217 |
|                  jbird                   |       458 |       468 |       476 |       485 |       494 |       520 |       563 |      2074 |
|                    Δ                     |     -3889 |     -4042 |     -4099 |     -4168 |     -4249 |     -4608 |     -4699 |      1857 |
|              Improvement %               |        89 |        90 |        90 |        90 |        90 |        90 |        89 |      1857 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4349 |      4514 |      4579 |      4653 |      4743 |      5132 |      5268 |       217 |
|                  jbird                   |       460 |       470 |       478 |       487 |       495 |       518 |       566 |      2074 |
|                    Δ                     |     -3889 |     -4044 |     -4101 |     -4166 |     -4248 |     -4614 |     -4702 |      1857 |
|              Improvement %               |        89 |        90 |        90 |        90 |        90 |        90 |        89 |      1857 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       230 |       222 |       219 |       215 |       211 |       195 |       190 |       217 |
|                  jbird                   |      2184 |      2139 |      2099 |      2063 |      2025 |      1922 |      1778 |      2074 |
|                    Δ                     |      1954 |      1917 |      1880 |      1848 |      1814 |      1727 |      1588 |      1857 |
|              Improvement %               |       850 |       864 |       858 |       860 |       860 |       886 |       836 |      1857 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        81 |       129 |       175 |       203 |       220 |       222 |       217 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2074 |
|                    Δ                     |        -1 |       -48 |       -96 |      -142 |      -170 |      -187 |      -189 |      1857 |
|              Improvement %               |         3 |        59 |        74 |        81 |        84 |        85 |        85 |      1857 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       217 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1857 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       217 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1857 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       217 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1857 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1857 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       217 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2074 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1857 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1857 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       125 |       125 |       125 |       125 |       132 |       132 |       217 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2074 |
|                    Δ                     |      -112 |      -112 |      -112 |      -112 |      -112 |      -119 |      -119 |      1857 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1857 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       217 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1857 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1857 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4441 |      4579 |      4645 |      4714 |      4780 |      5050 |      5223 |       215 |
|                  jbird                   |       490 |       505 |       514 |       523 |       534 |       558 |       607 |      1924 |
|                    Δ                     |     -3951 |     -4074 |     -4131 |     -4191 |     -4246 |     -4492 |     -4616 |      1709 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      1709 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4442 |      4575 |      4645 |      4714 |      4776 |      5042 |      5229 |       215 |
|                  jbird                   |       492 |       507 |       516 |       525 |       535 |       557 |       610 |      1924 |
|                    Δ                     |     -3950 |     -4068 |     -4129 |     -4189 |     -4241 |     -4485 |     -4619 |      1709 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      1709 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       225 |       219 |       215 |       212 |       209 |       198 |       191 |       215 |
|                  jbird                   |      2040 |      1981 |      1946 |      1912 |      1875 |      1794 |      1649 |      1924 |
|                    Δ                     |      1815 |      1762 |      1731 |      1700 |      1666 |      1596 |      1458 |      1709 |
|              Improvement %               |       807 |       805 |       805 |       802 |       797 |       806 |       763 |      1709 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        80 |       127 |       175 |       201 |       218 |       220 |       215 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1924 |
|                    Δ                     |        -1 |       -47 |       -94 |      -142 |      -168 |      -185 |      -187 |      1709 |
|              Improvement %               |         3 |        59 |        74 |        81 |        84 |        85 |        85 |      1709 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       215 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1709 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1709 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       215 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1709 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1709 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       215 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1709 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1709 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       215 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1924 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1709 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1709 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       125 |       126 |       126 |       126 |       132 |       132 |       215 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1924 |
|                    Δ                     |      -112 |      -112 |      -113 |      -113 |      -113 |      -118 |      -118 |      1709 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        89 |      1709 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       215 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1709 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1709 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43660 |     43844 |     44007 |     44204 |     44335 |     44960 |     44960 |        23 |
|                  jbird                   |      4502 |      4637 |      4682 |      4747 |      4809 |      4952 |      5119 |       213 |
|                    Δ                     |    -39158 |    -39207 |    -39325 |    -39457 |    -39526 |    -40008 |    -39841 |       190 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |       190 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43638 |     43811 |     44007 |     44171 |     44302 |     44945 |     44945 |        23 |
|                  jbird                   |      4504 |      4637 |      4682 |      4747 |      4809 |      4948 |      5122 |       213 |
|                    Δ                     |    -39134 |    -39174 |    -39325 |    -39424 |    -39493 |    -39997 |    -39823 |       190 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |       190 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        22 |        22 |        23 |
|                  jbird                   |       222 |       216 |       214 |       211 |       208 |       202 |       195 |       213 |
|                    Δ                     |       199 |       193 |       191 |       188 |       185 |       180 |       173 |       190 |
|              Improvement %               |       865 |       839 |       830 |       817 |       804 |       818 |       786 |       190 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        58 |       102 |       154 |       206 |       232 |       249 |       249 |        23 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       213 |
|                    Δ                     |       -14 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       190 |
|              Improvement %               |        24 |        55 |        70 |        78 |        80 |        82 |        82 |       190 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       190 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       190 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       190 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       190 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       213 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       190 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       190 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       213 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       190 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       190 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1226 |      1227 |      1227 |      1228 |      1228 |      1229 |      1229 |        23 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       213 |
|                    Δ                     |     -1098 |     -1099 |     -1099 |     -1100 |     -1100 |     -1100 |     -1099 |       190 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       190 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       213 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       190 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       190 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45442 |     45679 |     45974 |     46334 |     46498 |     47579 |     47579 |        22 |
|                  jbird                   |      4933 |      5059 |      5120 |      5181 |      5259 |      5382 |      5492 |       195 |
|                    Δ                     |    -40509 |    -40620 |    -40854 |    -41153 |    -41239 |    -42197 |    -42087 |       173 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       173 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45428 |     45679 |     45941 |     46301 |     46465 |     47563 |     47563 |        22 |
|                  jbird                   |      4927 |      5063 |      5120 |      5181 |      5259 |      5386 |      5484 |       195 |
|                    Δ                     |    -40501 |    -40616 |    -40821 |    -41120 |    -41206 |    -42177 |    -42079 |       173 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       173 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        22 |        21 |        21 |        22 |
|                  jbird                   |       203 |       198 |       195 |       193 |       190 |       186 |       182 |       195 |
|                    Δ                     |       181 |       176 |       173 |       171 |       168 |       165 |       161 |       173 |
|              Improvement %               |       823 |       800 |       786 |       777 |       764 |       786 |       767 |       173 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        58 |       102 |       145 |       197 |       223 |       240 |       240 |        22 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |       -14 |       -56 |       -99 |      -151 |      -177 |      -194 |      -194 |       173 |
|              Improvement %               |        24 |        55 |        68 |        77 |        79 |        81 |        81 |       173 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       173 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       173 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       173 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       173 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       195 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       173 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       173 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1262 |      1262 |      1262 |      1264 |      1264 |      1264 |      1264 |        22 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |     -1128 |     -1128 |     -1128 |     -1129 |     -1129 |     -1128 |     -1128 |       173 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       173 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       173 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       173 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       516 |       544 |       559 |       569 |       588 |       635 |       706 |      1774 |
|                  jbird                   |        58 |        60 |        60 |        62 |        64 |        78 |       106 |     15393 |
|                    Δ                     |      -458 |      -484 |      -499 |      -507 |      -524 |      -557 |      -600 |     13619 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        85 |     13619 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       518 |       546 |       560 |       571 |       588 |       635 |       700 |      1774 |
|                  jbird                   |        59 |        61 |        62 |        64 |        66 |        79 |       100 |     15393 |
|                    Δ                     |      -459 |      -485 |      -498 |      -507 |      -522 |      -556 |      -600 |     13619 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        86 |     13619 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1937 |      1839 |      1792 |      1757 |      1702 |      1576 |      1416 |      1774 |
|                  jbird                   |     17366 |     16783 |     16559 |     16135 |     15687 |     12887 |      9397 |     15393 |
|                    Δ                     |     15429 |     14944 |     14767 |     14378 |     13985 |     11311 |      7981 |     13619 |
|              Improvement %               |       797 |       813 |       824 |       818 |       822 |       718 |       564 |     13619 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        83 |       135 |       187 |       218 |       235 |       238 |      1774 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15393 |
|                    Δ                     |         0 |       -51 |      -103 |      -155 |      -186 |      -203 |      -206 |     13619 |
|              Improvement %               |         0 |        61 |        76 |        83 |        85 |        86 |        87 |     13619 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1774 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13619 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13619 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1774 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13619 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13619 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1774 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13619 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13619 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1774 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15393 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13619 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13619 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15359 |     15401 |     15409 |     15417 |     15442 |     16253 |     16292 |      1774 |
|                  jbird                   |      1629 |      1630 |      1631 |      1631 |      1632 |      1650 |      1681 |     15393 |
|                    Δ                     |    -13730 |    -13771 |    -13778 |    -13786 |    -13810 |    -14603 |    -14611 |     13619 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     13619 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1774 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13619 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13619 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       512 |       540 |       554 |       564 |       582 |       646 |       684 |      1788 |
|                  jbird                   |        63 |        65 |        65 |        67 |        69 |        83 |       112 |     14278 |
|                    Δ                     |      -449 |      -475 |      -489 |      -497 |      -513 |      -563 |      -572 |     12490 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        84 |     12490 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       514 |       542 |       556 |       566 |       582 |       647 |       686 |      1788 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        85 |       105 |     14278 |
|                    Δ                     |      -450 |      -476 |      -489 |      -497 |      -511 |      -562 |      -581 |     12490 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        85 |     12490 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1954 |      1853 |      1807 |      1772 |      1719 |      1550 |      1462 |      1788 |
|                  jbird                   |     15936 |     15511 |     15319 |     14847 |     14471 |     11999 |      8909 |     14278 |
|                    Δ                     |     13982 |     13658 |     13512 |     13075 |     12752 |     10449 |      7447 |     12490 |
|              Improvement %               |       716 |       737 |       748 |       738 |       742 |       674 |       509 |     12490 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        84 |       134 |       186 |       218 |       237 |       239 |      1788 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14278 |
|                    Δ                     |         0 |       -52 |      -102 |      -154 |      -186 |      -205 |      -207 |     12490 |
|              Improvement %               |         0 |        62 |        76 |        83 |        85 |        86 |        87 |     12490 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1788 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12490 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1788 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12490 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1788 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12490 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12490 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1788 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14278 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12490 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12490 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15339 |     15376 |     15393 |     15409 |     15426 |     16245 |     16280 |      1788 |
|                  jbird                   |      1707 |      1708 |      1709 |      1709 |      1710 |      1726 |      1760 |     14278 |
|                    Δ                     |    -13632 |    -13668 |    -13684 |    -13700 |    -13716 |    -14519 |    -14520 |     12490 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     12490 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1788 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12490 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12490 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2267 |      2406 |      2460 |      2521 |      2609 |      2847 |      3289 |       404 |
|                  jbird                   |        61 |        66 |        70 |        73 |        75 |        85 |       126 |     13693 |
|                    Δ                     |     -2206 |     -2340 |     -2390 |     -2448 |     -2534 |     -2762 |     -3163 |     13289 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     13289 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2268 |      2404 |      2460 |      2521 |      2611 |      2849 |      3292 |       404 |
|                  jbird                   |        63 |        68 |        71 |        74 |        77 |        86 |       129 |     13693 |
|                    Δ                     |     -2205 |     -2336 |     -2389 |     -2447 |     -2534 |     -2763 |     -3163 |     13289 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     13289 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       441 |       416 |       407 |       397 |       383 |       351 |       304 |       404 |
|                  jbird                   |     16327 |     15111 |     14367 |     13775 |     13335 |     11815 |      7937 |     13693 |
|                    Δ                     |     15886 |     14695 |     13960 |     13378 |     12952 |     11464 |      7633 |     13289 |
|              Improvement %               |      3602 |      3532 |      3430 |      3370 |      3382 |      3266 |      2511 |     13289 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        40 |        48 |        57 |        62 |        65 |        65 |       404 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     13693 |
|                    Δ                     |         0 |        -8 |       -16 |       -25 |       -30 |       -33 |       -33 |     13289 |
|              Improvement %               |         0 |        20 |        33 |        44 |        48 |        51 |        51 |     13289 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     13289 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13289 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     13289 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13289 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       404 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     13289 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     13289 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       404 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13693 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     13289 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     13289 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     76386 |     76481 |     76481 |     76481 |     76481 |     81330 |     81575 |       404 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2211 |     13693 |
|                    Δ                     |    -74432 |    -74526 |    -74526 |    -74526 |    -74526 |    -79360 |    -79364 |     13289 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        98 |        97 |     13289 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       404 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     13289 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13289 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56211 |     56689 |     56918 |     57278 |     57508 |     58252 |     58252 |        18 |
|                  jbird                   |      3193 |      3326 |      3373 |      3416 |      3457 |      3549 |      3686 |       296 |
|                    Δ                     |    -53018 |    -53363 |    -53545 |    -53862 |    -54051 |    -54703 |    -54566 |       278 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       278 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56185 |     56689 |     56885 |     57246 |     57508 |     58241 |     58241 |        18 |
|                  jbird                   |      3195 |      3328 |      3375 |      3416 |      3455 |      3553 |      3679 |       296 |
|                    Δ                     |    -52990 |    -53361 |    -53510 |    -53830 |    -54053 |    -54688 |    -54562 |       278 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       278 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        18 |        18 |        18 |        17 |        17 |        17 |        17 |        18 |
|                  jbird                   |       313 |       301 |       296 |       293 |       289 |       282 |       271 |       296 |
|                    Δ                     |       295 |       283 |       278 |       276 |       272 |       265 |       254 |       278 |
|              Improvement %               |      1639 |      1572 |      1544 |      1624 |      1600 |      1559 |      1494 |       278 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |        92 |       126 |       169 |       195 |       203 |       203 |        18 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       296 |
|                    Δ                     |       -20 |       -53 |       -87 |      -130 |      -156 |      -164 |      -164 |       278 |
|              Improvement %               |        35 |        58 |        69 |        77 |        80 |        81 |        81 |       278 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       278 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       278 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       296 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       278 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       278 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        18 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       296 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       278 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       278 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1759 |      1759 |      1759 |      1759 |      1759 |      1759 |      1759 |        18 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       296 |
|                    Δ                     |     -1643 |     -1643 |     -1643 |     -1643 |     -1643 |     -1643 |     -1642 |       278 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       278 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       296 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       278 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       278 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       130 |       134 |       137 |       141 |       146 |       167 |       188 |      7036 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        30 |        69 |     40240 |
|                    Δ                     |      -110 |      -113 |      -116 |      -119 |      -124 |      -137 |      -119 |     33204 |
|              Improvement %               |        85 |        84 |        85 |        84 |        85 |        82 |        63 |     33204 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       132 |       136 |       138 |       143 |       148 |       163 |       191 |      7036 |
|                  jbird                   |        22 |        22 |        22 |        24 |        24 |        32 |        62 |     40240 |
|                    Δ                     |      -110 |      -114 |      -116 |      -119 |      -124 |      -131 |      -129 |     33204 |
|              Improvement %               |        83 |        84 |        84 |        83 |        84 |        80 |        68 |     33204 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7663 |      7479 |      7331 |      7111 |      6867 |      5979 |      5306 |      7036 |
|                  jbird                   |     49793 |     48799 |     48319 |     45983 |     44703 |     33663 |     14397 |     40240 |
|                    Δ                     |     42130 |     41320 |     40988 |     38872 |     37836 |     27684 |      9091 |     33204 |
|              Improvement %               |       550 |       552 |       559 |       547 |       551 |       463 |       171 |     33204 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        44 |        57 |        70 |        78 |        82 |        83 |      7036 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40240 |
|                    Δ                     |         0 |       -12 |       -25 |       -38 |       -46 |       -50 |       -51 |     33204 |
|              Improvement %               |         0 |        27 |        44 |        54 |        59 |        61 |        61 |     33204 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      7036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     33204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33204 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      7036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     33204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33204 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      7036 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     33204 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     33204 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      7036 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40240 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     33204 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     33204 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2997 |      2998 |      3002 |      3006 |      3006 |      3125 |      3177 |      7036 |
|                  jbird                   |       558 |       559 |       559 |       560 |       560 |       570 |       600 |     40240 |
|                    Δ                     |     -2439 |     -2439 |     -2443 |     -2446 |     -2446 |     -2555 |     -2577 |     33204 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        82 |        81 |     33204 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      7036 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     33204 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     33204 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1445 |      1547 |      1583 |      1625 |      1676 |      1794 |      1892 |       627 |
|                  jbird                   |        53 |        55 |        55 |        57 |        59 |        70 |       105 |     16820 |
|                    Δ                     |     -1392 |     -1492 |     -1528 |     -1568 |     -1617 |     -1724 |     -1787 |     16193 |
|              Improvement %               |        96 |        96 |        97 |        96 |        96 |        96 |        94 |     16193 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1447 |      1547 |      1584 |      1627 |      1678 |      1796 |      1895 |       627 |
|                  jbird                   |        54 |        56 |        57 |        58 |        61 |        72 |       108 |     16820 |
|                    Δ                     |     -1393 |     -1491 |     -1527 |     -1569 |     -1617 |     -1724 |     -1787 |     16193 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     16193 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       692 |       647 |       632 |       616 |       597 |       558 |       529 |       627 |
|                  jbird                   |     18928 |     18351 |     18095 |     17695 |     17023 |     14311 |      9547 |     16820 |
|                    Δ                     |     18236 |     17704 |     17463 |     17079 |     16426 |     13753 |      9018 |     16193 |
|              Improvement %               |      2635 |      2736 |      2763 |      2773 |      2751 |      2465 |      1705 |     16193 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        45 |        59 |        73 |        81 |        87 |        87 |       627 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16820 |
|                    Δ                     |         0 |       -13 |       -27 |       -41 |       -49 |       -55 |       -55 |     16193 |
|              Improvement %               |         0 |        29 |        46 |        56 |        60 |        63 |        63 |     16193 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     16193 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16193 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     16193 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16193 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       627 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     16193 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     16193 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       627 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16820 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     16193 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16193 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     48382 |     48431 |     48431 |     48431 |     48464 |     51380 |     51519 |       627 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1573 |      1753 |     16820 |
|                    Δ                     |    -46820 |    -46868 |    -46868 |    -46868 |    -46901 |    -49807 |    -49766 |     16193 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     16193 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       627 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     16193 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     16193 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1025 |      1073 |      1099 |      1121 |      1139 |      1231 |      1302 |       907 |
|                  jbird                   |        31 |        33 |        35 |        36 |        38 |        45 |        88 |     25970 |
|                    Δ                     |      -994 |     -1040 |     -1064 |     -1085 |     -1101 |     -1186 |     -1214 |     25063 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25063 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1026 |      1075 |      1100 |      1122 |      1140 |      1233 |      1297 |       907 |
|                  jbird                   |        33 |        35 |        36 |        38 |        40 |        48 |        80 |     25970 |
|                    Δ                     |      -993 |     -1040 |     -1064 |     -1084 |     -1100 |     -1185 |     -1217 |     25063 |
|              Improvement %               |        97 |        97 |        97 |        97 |        96 |        96 |        94 |     25063 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       976 |       932 |       911 |       892 |       878 |       813 |       768 |       907 |
|                  jbird                   |     32086 |     30047 |     28927 |     27983 |     26527 |     22079 |     11429 |     25970 |
|                    Δ                     |     31110 |     29115 |     28016 |     27091 |     25649 |     21266 |     10661 |     25063 |
|              Improvement %               |      3188 |      3124 |      3075 |      3037 |      2921 |      2616 |      1388 |     25063 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        60 |        88 |       118 |       136 |       145 |       147 |       907 |
|                  jbird                   |        31 |        31 |        31 |        32 |        32 |        32 |        32 |     25970 |
|                    Δ                     |         0 |       -29 |       -57 |       -86 |      -104 |      -113 |      -115 |     25063 |
|              Improvement %               |         0 |        48 |        65 |        73 |        76 |        78 |        78 |     25063 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       907 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     25063 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25063 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       907 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     25063 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25063 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       907 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     25063 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     25063 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       907 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25970 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     25063 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     25063 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     30201 |     30228 |     30228 |     30245 |     30278 |     31998 |     32227 |       907 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1018 |     25970 |
|                    Δ                     |    -29254 |    -29281 |    -29281 |    -29298 |    -29331 |    -31045 |    -31209 |     25063 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     25063 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       907 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     25063 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     25063 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     86875 |     92479 |     94783 |     97727 |    101759 |    117823 |    139292 |     10057 |
|                  jbird                   |      7333 |      7543 |      7583 |      7835 |      8083 |      9047 |     37542 |     90115 |
|                    Δ                     |    -79542 |    -84936 |    -87200 |    -89892 |    -93676 |   -108776 |   -101750 |     80058 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        73 |     80058 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88666 |     94271 |     96575 |     99583 |    103679 |    116159 |    137125 |     10057 |
|                  jbird                   |      8958 |      9215 |      9295 |      9583 |      9879 |     11631 |     32208 |     90115 |
|                    Δ                     |    -79708 |    -85056 |    -87280 |    -90000 |    -93800 |   -104528 |   -104917 |     80058 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        77 |     80058 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        12 |        11 |        11 |        10 |        10 |         8 |         7 |     10057 |
|                  jbird                   |       136 |       133 |       132 |       128 |       124 |       111 |        27 |     90115 |
|                    Δ                     |       124 |       122 |       121 |       118 |       114 |       103 |        20 |     80058 |
|              Improvement %               |      1033 |      1109 |      1100 |      1180 |      1140 |      1288 |       286 |     80058 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |       191 |       349 |       514 |       611 |       669 |       677 |     10057 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     90115 |
|                    Δ                     |         0 |      -159 |      -317 |      -482 |      -579 |      -637 |      -645 |     80058 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     80058 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     10057 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     80058 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80058 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |     10057 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     80058 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80058 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |     10057 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     80058 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     80058 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |     10057 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90115 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     80058 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     80058 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2497 |      2515 |      2523 |      2535 |      2548 |      2583 |      2630 |     10057 |
|                  jbird                   |       204 |       204 |       204 |       204 |       204 |       209 |       227 |     90115 |
|                    Δ                     |     -2293 |     -2311 |     -2319 |     -2331 |     -2344 |     -2374 |     -2403 |     80058 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     80058 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     10057 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     80058 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     80058 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7950 |      8081 |      8188 |      8290 |      8372 |      8675 |      8796 |       122 |
|                  jbird                   |       625 |       649 |       659 |       672 |       686 |       717 |       800 |      1502 |
|                    Δ                     |     -7325 |     -7432 |     -7529 |     -7618 |     -7686 |     -7958 |     -7996 |      1380 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1380 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7949 |      8081 |      8184 |      8294 |      8368 |      8684 |      8800 |       122 |
|                  jbird                   |       627 |       651 |       661 |       674 |       687 |       718 |       803 |      1502 |
|                    Δ                     |     -7322 |     -7430 |     -7523 |     -7620 |     -7681 |     -7966 |     -7997 |      1380 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1380 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       124 |       122 |       121 |       119 |       115 |       114 |       122 |
|                  jbird                   |      1599 |      1541 |      1518 |      1488 |      1459 |      1394 |      1250 |      1502 |
|                    Δ                     |      1473 |      1417 |      1396 |      1367 |      1340 |      1279 |      1136 |      1380 |
|              Improvement %               |      1169 |      1143 |      1144 |      1130 |      1126 |      1112 |       996 |      1380 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        60 |        84 |       110 |       125 |       134 |       135 |       122 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1502 |
|                    Δ                     |         0 |       -27 |       -51 |       -77 |       -92 |      -101 |      -102 |      1380 |
|              Improvement %               |         0 |        45 |        61 |        70 |        74 |        75 |        76 |      1380 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       122 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1380 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1380 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       122 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1380 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1380 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       122 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1380 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1380 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       122 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1502 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1380 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1380 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       195 |       196 |       196 |       196 |       196 |       203 |       205 |       122 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1502 |
|                    Δ                     |      -179 |      -180 |      -180 |      -180 |      -180 |      -186 |      -188 |      1380 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1380 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       122 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1380 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1380 |

<p>
</details>

