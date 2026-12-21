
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
|                swiftyjson                |      8509 |      8684 |      8806 |      8921 |      9134 |      9847 |     10017 |       113 |
|                  jbird                   |       884 |       908 |       923 |       942 |       962 |      1248 |      6754 |      1053 |
|                    Δ                     |     -7625 |     -7776 |     -7883 |     -7979 |     -8172 |     -8599 |     -3263 |       940 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        87 |        33 |       940 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8502 |      8684 |      8798 |      8929 |      9134 |      9847 |     10019 |       113 |
|                  jbird                   |       886 |       910 |       925 |       943 |       961 |      1249 |      1433 |      1053 |
|                    Δ                     |     -7616 |     -7774 |     -7873 |     -7986 |     -8173 |     -8598 |     -8586 |       940 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        87 |        86 |       940 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       118 |       115 |       114 |       112 |       110 |       102 |       100 |       113 |
|                  jbird                   |      1131 |      1101 |      1083 |      1062 |      1040 |       801 |       148 |      1053 |
|                    Δ                     |      1013 |       986 |       969 |       950 |       930 |       699 |        48 |       940 |
|              Improvement %               |       858 |       857 |       850 |       848 |       845 |       685 |        48 |       940 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        86 |       133 |       181 |       211 |       228 |       232 |       113 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1053 |
|                    Δ                     |        -1 |       -52 |       -99 |      -147 |      -177 |      -194 |      -198 |       940 |
|              Improvement %               |         3 |        60 |        74 |        81 |        84 |        85 |        85 |       940 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       113 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       113 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       940 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       113 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1053 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       940 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       940 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       113 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1053 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       940 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       940 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       249 |       249 |       249 |       249 |       249 |       263 |       263 |       113 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1053 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -237 |      -237 |       940 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       940 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       113 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1053 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       940 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       940 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8851 |      9101 |      9208 |      9322 |      9486 |      9871 |     10073 |       109 |
|                  jbird                   |       971 |      1001 |      1020 |      1037 |      1054 |      1107 |      6822 |       969 |
|                    Δ                     |     -7880 |     -8100 |     -8188 |     -8285 |     -8432 |     -8764 |     -3251 |       860 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        32 |       860 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8853 |      9101 |      9200 |      9322 |      9486 |      9871 |     10073 |       109 |
|                  jbird                   |       973 |      1003 |      1022 |      1038 |      1053 |      1107 |      1211 |       969 |
|                    Δ                     |     -7880 |     -8098 |     -8178 |     -8284 |     -8433 |     -8764 |     -8862 |       860 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       860 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       113 |       110 |       109 |       107 |       105 |       101 |        99 |       109 |
|                  jbird                   |      1030 |       999 |       980 |       964 |       949 |       904 |       147 |       969 |
|                    Δ                     |       917 |       889 |       871 |       857 |       844 |       803 |        48 |       860 |
|              Improvement %               |       812 |       808 |       799 |       801 |       804 |       795 |        48 |       860 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        82 |       131 |       178 |       207 |       221 |       225 |       109 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       969 |
|                    Δ                     |        -1 |       -48 |       -97 |      -144 |      -173 |      -187 |      -191 |       860 |
|              Improvement %               |         3 |        59 |        74 |        81 |        84 |        85 |        85 |       860 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       860 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       860 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       109 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       969 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       860 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       860 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       109 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       969 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       860 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       860 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       258 |       258 |       258 |       258 |       258 |       272 |       272 |       109 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       969 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -245 |      -244 |       860 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       860 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       109 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       969 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       860 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       860 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2062 |      2130 |      2175 |      2208 |      2245 |      2390 |      2433 |       459 |
|                  jbird                   |       224 |       230 |       234 |       239 |       245 |       266 |       407 |      4159 |
|                    Δ                     |     -1838 |     -1900 |     -1941 |     -1969 |     -2000 |     -2124 |     -2026 |      3700 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        83 |      3700 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2065 |      2132 |      2175 |      2210 |      2243 |      2392 |      2427 |       459 |
|                  jbird                   |       225 |       231 |       236 |       241 |       247 |       263 |       409 |      4159 |
|                    Δ                     |     -1840 |     -1901 |     -1939 |     -1969 |     -1996 |     -2129 |     -2018 |      3700 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        83 |      3700 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       485 |       470 |       460 |       453 |       446 |       419 |       411 |       459 |
|                  jbird                   |      4472 |      4355 |      4271 |      4191 |      4083 |      3767 |      2457 |      4159 |
|                    Δ                     |      3987 |      3885 |      3811 |      3738 |      3637 |      3348 |      2046 |      3700 |
|              Improvement %               |       822 |       827 |       828 |       825 |       815 |       799 |       498 |      3700 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        82 |       134 |       182 |       214 |       231 |       235 |       459 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      4159 |
|                    Δ                     |         0 |       -50 |      -102 |      -150 |      -182 |      -199 |      -203 |      3700 |
|              Improvement %               |         0 |        61 |        76 |        82 |        85 |        86 |        86 |      3700 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       459 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3700 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       459 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3700 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       459 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3700 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3700 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       459 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3700 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3700 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61653 |     61735 |     61735 |     61768 |     61800 |     65143 |     65166 |       459 |
|                  jbird                   |      6430 |      6435 |      6439 |      6439 |      6447 |      6496 |      6612 |      4159 |
|                    Δ                     |    -55223 |    -55300 |    -55296 |    -55329 |    -55353 |    -58647 |    -58554 |      3700 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3700 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       459 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3700 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3700 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2176 |      2255 |      2292 |      2331 |      2361 |      2605 |      2705 |       434 |
|                  jbird                   |       249 |       254 |       260 |       265 |       272 |       298 |       347 |      3772 |
|                    Δ                     |     -1927 |     -2001 |     -2032 |     -2066 |     -2089 |     -2307 |     -2358 |      3338 |
|              Improvement %               |        89 |        89 |        89 |        89 |        88 |        89 |        87 |      3338 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2178 |      2259 |      2292 |      2331 |      2359 |      2609 |      2707 |       434 |
|                  jbird                   |       250 |       256 |       262 |       267 |       274 |       298 |       348 |      3772 |
|                    Δ                     |     -1928 |     -2003 |     -2030 |     -2064 |     -2085 |     -2311 |     -2359 |      3338 |
|              Improvement %               |        89 |        89 |        89 |        89 |        88 |        89 |        87 |      3338 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       460 |       444 |       437 |       429 |       424 |       384 |       370 |       434 |
|                  jbird                   |      4020 |      3931 |      3847 |      3775 |      3679 |      3351 |      2884 |      3772 |
|                    Δ                     |      3560 |      3487 |      3410 |      3346 |      3255 |      2967 |      2514 |      3338 |
|              Improvement %               |       774 |       785 |       780 |       780 |       768 |       773 |       679 |      3338 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        80 |       127 |       176 |       205 |       222 |       222 |       434 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3772 |
|                    Δ                     |         0 |       -48 |       -95 |      -144 |      -173 |      -190 |      -190 |      3338 |
|              Improvement %               |         0 |        60 |        75 |        82 |        84 |        86 |        86 |      3338 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       434 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3338 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       434 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3338 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       434 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3338 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3338 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       434 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3772 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3338 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3338 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     63577 |     63635 |     63668 |     63701 |     63734 |     67043 |     67091 |       434 |
|                  jbird                   |      6742 |      6750 |      6750 |      6754 |      6762 |      6812 |      6933 |      3772 |
|                    Δ                     |    -56835 |    -56885 |    -56918 |    -56947 |    -56972 |    -60231 |    -60158 |      3338 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      3338 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       434 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3338 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3338 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4329 |      4473 |      4522 |      4583 |      4653 |      4858 |      5003 |       221 |
|                  jbird                   |       449 |       463 |       470 |       480 |       490 |       519 |       642 |      2099 |
|                    Δ                     |     -3880 |     -4010 |     -4052 |     -4103 |     -4163 |     -4339 |     -4361 |      1878 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        89 |        87 |      1878 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4323 |      4469 |      4522 |      4583 |      4657 |      4854 |      4999 |       221 |
|                  jbird                   |       451 |       465 |       472 |       482 |       491 |       520 |       643 |      2099 |
|                    Δ                     |     -3872 |     -4004 |     -4050 |     -4101 |     -4166 |     -4334 |     -4356 |      1878 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        89 |        87 |      1878 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       231 |       224 |       221 |       218 |       215 |       206 |       200 |       221 |
|                  jbird                   |      2227 |      2161 |      2129 |      2085 |      2043 |      1927 |      1558 |      2099 |
|                    Δ                     |      1996 |      1937 |      1908 |      1867 |      1828 |      1721 |      1358 |      1878 |
|              Improvement %               |       864 |       865 |       863 |       856 |       850 |       835 |       679 |      1878 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        82 |       128 |       178 |       207 |       224 |       224 |       221 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2099 |
|                    Δ                     |        -1 |       -49 |       -95 |      -145 |      -174 |      -191 |      -191 |      1878 |
|              Improvement %               |         3 |        60 |        74 |        81 |        84 |        85 |        85 |      1878 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1878 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1878 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1878 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1878 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       221 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1878 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1878 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       221 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2099 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1878 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1878 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       126 |       126 |       126 |       126 |       133 |       133 |       221 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2099 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -120 |      -120 |      1878 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1878 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       221 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1878 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1878 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4324 |      4415 |      4477 |      4526 |      4575 |      4899 |      4935 |       223 |
|                  jbird                   |       490 |       504 |       516 |       525 |       536 |       569 |       667 |      1921 |
|                    Δ                     |     -3834 |     -3911 |     -3961 |     -4001 |     -4039 |     -4330 |     -4268 |      1698 |
|              Improvement %               |        89 |        89 |        88 |        88 |        88 |        88 |        86 |      1698 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4324 |      4420 |      4473 |      4526 |      4571 |      4891 |      4933 |       223 |
|                  jbird                   |       491 |       506 |       518 |       527 |       537 |       570 |       669 |      1921 |
|                    Δ                     |     -3833 |     -3914 |     -3955 |     -3999 |     -4034 |     -4321 |     -4264 |      1698 |
|              Improvement %               |        89 |        89 |        88 |        88 |        88 |        88 |        86 |      1698 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       231 |       227 |       224 |       221 |       219 |       204 |       203 |       223 |
|                  jbird                   |      2043 |      1983 |      1939 |      1907 |      1868 |      1757 |      1499 |      1921 |
|                    Δ                     |      1812 |      1756 |      1715 |      1686 |      1649 |      1553 |      1296 |      1698 |
|              Improvement %               |       784 |       774 |       766 |       763 |       753 |       761 |       638 |      1698 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        80 |       130 |       179 |       209 |       224 |       227 |       223 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1921 |
|                    Δ                     |         0 |       -47 |       -97 |      -146 |      -176 |      -191 |      -194 |      1698 |
|              Improvement %               |         0 |        59 |        75 |        82 |        84 |        85 |        85 |      1698 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1698 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1698 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1698 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1698 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       223 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1698 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1698 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       223 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1921 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1698 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1698 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       124 |       124 |       124 |       124 |       125 |       131 |       131 |       223 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1921 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -112 |      -117 |      -117 |      1698 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        89 |      1698 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       223 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1698 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1698 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43769 |     44007 |     44302 |     44663 |     44859 |     45609 |     45609 |        23 |
|                  jbird                   |      4492 |      4616 |      4678 |      4735 |      4805 |      4948 |      5039 |       214 |
|                    Δ                     |    -39277 |    -39391 |    -39624 |    -39928 |    -40054 |    -40661 |    -40570 |       191 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        89 |       191 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43757 |     44007 |     44270 |     44663 |     44859 |     45590 |     45590 |        23 |
|                  jbird                   |      4494 |      4616 |      4678 |      4735 |      4801 |      4948 |      5034 |       214 |
|                    Δ                     |    -39263 |    -39391 |    -39592 |    -39928 |    -40058 |    -40642 |    -40556 |       191 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        89 |       191 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       223 |       217 |       214 |       211 |       208 |       202 |       198 |       214 |
|                    Δ                     |       200 |       194 |       191 |       189 |       186 |       180 |       176 |       191 |
|              Improvement %               |       870 |       843 |       830 |       859 |       845 |       818 |       800 |       191 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        58 |       102 |       154 |       206 |       232 |       249 |       249 |        23 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       214 |
|                    Δ                     |       -14 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       191 |
|              Improvement %               |        24 |        55 |        70 |        78 |        80 |        82 |        82 |       191 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       191 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       191 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       191 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       191 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       214 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       191 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       191 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       214 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       191 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       191 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1232 |      1232 |      1232 |      1233 |      1233 |      1234 |      1234 |        23 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       129 |       214 |
|                    Δ                     |     -1104 |     -1104 |     -1104 |     -1105 |     -1105 |     -1105 |     -1105 |       191 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       191 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       214 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       191 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       191 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45231 |     45515 |     45711 |     46170 |     46776 |     46776 |     46776 |        22 |
|                  jbird                   |      4920 |      5071 |      5124 |      5181 |      5243 |      5394 |      5533 |       195 |
|                    Δ                     |    -40311 |    -40444 |    -40587 |    -40989 |    -41533 |    -41382 |    -41243 |       173 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       173 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45207 |     45515 |     45679 |     46170 |     46760 |     46764 |     46764 |        22 |
|                  jbird                   |      4921 |      5071 |      5124 |      5181 |      5247 |      5399 |      5535 |       195 |
|                    Δ                     |    -40286 |    -40444 |    -40555 |    -40989 |    -41513 |    -41365 |    -41229 |       173 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       173 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        21 |        21 |        21 |        22 |
|                  jbird                   |       203 |       197 |       195 |       193 |       191 |       185 |       181 |       195 |
|                    Δ                     |       181 |       175 |       173 |       171 |       170 |       164 |       160 |       173 |
|              Improvement %               |       823 |       795 |       786 |       777 |       810 |       781 |       762 |       173 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        58 |       102 |       145 |       197 |       223 |       241 |       241 |        22 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |       -14 |       -56 |       -99 |      -151 |      -177 |      -195 |      -195 |       173 |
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
|                swiftyjson                |      1257 |      1258 |      1258 |      1258 |      1259 |      1260 |      1260 |        22 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |     -1123 |     -1124 |     -1124 |     -1123 |     -1124 |     -1124 |     -1124 |       173 |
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
|                swiftyjson                |       522 |       545 |       557 |       572 |       601 |       653 |       754 |      1764 |
|                  jbird                   |        58 |        59 |        60 |        62 |        64 |        78 |       147 |     15523 |
|                    Δ                     |      -464 |      -486 |      -497 |      -510 |      -537 |      -575 |      -607 |     13759 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        81 |     13759 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       524 |       546 |       559 |       574 |       601 |       646 |       756 |      1764 |
|                  jbird                   |        59 |        60 |        61 |        64 |        66 |        79 |       154 |     15523 |
|                    Δ                     |      -465 |      -486 |      -498 |      -510 |      -535 |      -567 |      -602 |     13759 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        80 |     13759 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1914 |      1837 |      1795 |      1747 |      1666 |      1533 |      1327 |      1764 |
|                  jbird                   |     17391 |     17007 |     16783 |     16079 |     15679 |     12751 |      6784 |     15523 |
|                    Δ                     |     15477 |     15170 |     14988 |     14332 |     14013 |     11218 |      5457 |     13759 |
|              Improvement %               |       809 |       826 |       835 |       820 |       841 |       732 |       411 |     13759 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        82 |       134 |       184 |       217 |       233 |       236 |      1764 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15523 |
|                    Δ                     |         0 |       -50 |      -102 |      -152 |      -185 |      -201 |      -204 |     13759 |
|              Improvement %               |         0 |        61 |        76 |        83 |        85 |        86 |        86 |     13759 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1764 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13759 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13759 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1764 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13759 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13759 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1764 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13759 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13759 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1764 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15523 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13759 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13759 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15328 |     15360 |     15376 |     15385 |     15401 |     16228 |     16274 |      1764 |
|                  jbird                   |      1628 |      1629 |      1630 |      1631 |      1631 |      1649 |      1686 |     15523 |
|                    Δ                     |    -13700 |    -13731 |    -13746 |    -13754 |    -13770 |    -14579 |    -14588 |     13759 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     13759 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1764 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13759 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13759 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       567 |       593 |       606 |       619 |       635 |       663 |       761 |      1636 |
|                  jbird                   |        62 |        64 |        65 |        68 |        69 |        85 |       106 |     14287 |
|                    Δ                     |      -505 |      -529 |      -541 |      -551 |      -566 |      -578 |      -655 |     12651 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        86 |     12651 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       569 |       595 |       607 |       621 |       635 |       663 |       762 |      1636 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        86 |       102 |     14287 |
|                    Δ                     |      -505 |      -529 |      -540 |      -552 |      -564 |      -577 |      -660 |     12651 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        87 |     12651 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1764 |      1687 |      1652 |      1616 |      1576 |      1508 |      1315 |      1636 |
|                  jbird                   |     16064 |     15559 |     15375 |     14783 |     14415 |     11751 |      9449 |     14287 |
|                    Δ                     |     14300 |     13872 |     13723 |     13167 |     12839 |     10243 |      8134 |     12651 |
|              Improvement %               |       811 |       822 |       831 |       815 |       815 |       679 |       619 |     12651 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        79 |       126 |       174 |       201 |       219 |       222 |      1636 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14287 |
|                    Δ                     |         0 |       -47 |       -94 |      -142 |      -169 |      -187 |      -190 |     12651 |
|              Improvement %               |         0 |        59 |        75 |        82 |        84 |        85 |        86 |     12651 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1636 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12651 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12651 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1636 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12651 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12651 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1636 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12651 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12651 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1636 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14287 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12651 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12651 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16365 |     16409 |     16417 |     16425 |     16450 |     17269 |     17301 |      1636 |
|                  jbird                   |      1706 |      1707 |      1708 |      1709 |      1709 |      1727 |      1762 |     14287 |
|                    Δ                     |    -14659 |    -14702 |    -14709 |    -14716 |    -14741 |    -15542 |    -15539 |     12651 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     12651 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1636 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12651 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12651 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2268 |      2435 |      2488 |      2533 |      2587 |      2867 |      3017 |       401 |
|                  jbird                   |        57 |        64 |        66 |        69 |        71 |        84 |       128 |     14197 |
|                    Δ                     |     -2211 |     -2371 |     -2422 |     -2464 |     -2516 |     -2783 |     -2889 |     13796 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     13796 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2270 |      2437 |      2488 |      2533 |      2587 |      2871 |      3011 |       401 |
|                  jbird                   |        59 |        66 |        68 |        71 |        73 |        85 |       132 |     14197 |
|                    Δ                     |     -2211 |     -2371 |     -2420 |     -2462 |     -2514 |     -2786 |     -2879 |     13796 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     13796 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       441 |       411 |       402 |       395 |       387 |       349 |       331 |       401 |
|                  jbird                   |     17582 |     15663 |     15047 |     14471 |     14015 |     11847 |      7782 |     14197 |
|                    Δ                     |     17141 |     15252 |     14645 |     14076 |     13628 |     11498 |      7451 |     13796 |
|              Improvement %               |      3887 |      3711 |      3643 |      3564 |      3521 |      3295 |      2251 |     13796 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        40 |        48 |        57 |        62 |        65 |        65 |       401 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14197 |
|                    Δ                     |         0 |        -8 |       -16 |       -25 |       -30 |       -33 |       -33 |     13796 |
|              Improvement %               |         0 |        20 |        33 |        44 |        48 |        51 |        51 |     13796 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       401 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     13796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13796 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       401 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     13796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13796 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       401 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     13796 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     13796 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       401 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14197 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     13796 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     13796 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     77546 |     77595 |     77595 |     77660 |     77660 |     82444 |     82720 |       401 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2237 |     14197 |
|                    Δ                     |    -75592 |    -75640 |    -75640 |    -75705 |    -75705 |    -80474 |    -80483 |     13796 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        98 |        97 |     13796 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       401 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     13796 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13796 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56757 |     57213 |     57311 |     57639 |     57967 |     58236 |     58236 |        18 |
|                  jbird                   |      3199 |      3351 |      3404 |      3459 |      3508 |      3672 |      3716 |       293 |
|                    Δ                     |    -53558 |    -53862 |    -53907 |    -54180 |    -54459 |    -54564 |    -54520 |       275 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       275 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56740 |     57180 |     57311 |     57606 |     57934 |     58216 |     58216 |        18 |
|                  jbird                   |      3201 |      3353 |      3402 |      3455 |      3506 |      3678 |      3719 |       293 |
|                    Δ                     |    -53539 |    -53827 |    -53909 |    -54151 |    -54428 |    -54538 |    -54497 |       275 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       275 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        18 |        17 |        17 |        17 |        17 |        17 |        17 |        18 |
|                  jbird                   |       313 |       299 |       294 |       289 |       285 |       272 |       269 |       293 |
|                    Δ                     |       295 |       282 |       277 |       272 |       268 |       255 |       252 |       275 |
|              Improvement %               |      1639 |      1659 |      1629 |      1600 |      1576 |      1500 |      1482 |       275 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |        92 |       126 |       169 |       195 |       203 |       203 |        18 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       293 |
|                    Δ                     |       -20 |       -53 |       -87 |      -130 |      -156 |      -164 |      -164 |       275 |
|              Improvement %               |        35 |        58 |        69 |        77 |        80 |        81 |        81 |       275 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       275 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       275 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       293 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       275 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       275 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        18 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       293 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       275 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       275 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1719 |      1720 |      1720 |      1720 |      1720 |      1720 |      1720 |        18 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       293 |
|                    Δ                     |     -1603 |     -1604 |     -1604 |     -1604 |     -1604 |     -1604 |     -1603 |       275 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       275 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       293 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       275 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       275 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       133 |       136 |       137 |       139 |       142 |       167 |       262 |      7031 |
|                  jbird                   |        20 |        21 |        21 |        21 |        22 |        30 |        63 |     40619 |
|                    Δ                     |      -113 |      -115 |      -116 |      -118 |      -120 |      -137 |      -199 |     33588 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        82 |        76 |     33588 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       135 |       137 |       139 |       141 |       144 |       162 |       264 |      7031 |
|                  jbird                   |        22 |        22 |        22 |        23 |        24 |        33 |        71 |     40619 |
|                    Δ                     |      -113 |      -115 |      -117 |      -118 |      -120 |      -129 |      -193 |     33588 |
|              Improvement %               |        84 |        84 |        84 |        84 |        83 |        80 |        73 |     33588 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7521 |      7379 |      7279 |      7183 |      7027 |      5987 |      3815 |      7031 |
|                  jbird                   |     49689 |     48799 |     48511 |     47167 |     45471 |     33247 |     15957 |     40619 |
|                    Δ                     |     42168 |     41420 |     41232 |     39984 |     38444 |     27260 |     12142 |     33588 |
|              Improvement %               |       561 |       561 |       566 |       557 |       547 |       455 |       318 |     33588 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        45 |        57 |        70 |        78 |        83 |        83 |      7031 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40619 |
|                    Δ                     |         0 |       -13 |       -25 |       -38 |       -46 |       -51 |       -51 |     33588 |
|              Improvement %               |         0 |        29 |        44 |        54 |        59 |        61 |        61 |     33588 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      7031 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     33588 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33588 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      7031 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     33588 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33588 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      7031 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     33588 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     33588 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      7031 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40619 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     33588 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     33588 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3018 |      3019 |      3021 |      3027 |      3027 |      3146 |      3193 |      7031 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       602 |     40619 |
|                    Δ                     |     -2461 |     -2461 |     -2463 |     -2468 |     -2468 |     -2578 |     -2591 |     33588 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        81 |     33588 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      7031 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     33588 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     33588 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1437 |      1534 |      1573 |      1605 |      1635 |      1784 |      1864 |       634 |
|                  jbird                   |        49 |        52 |        54 |        55 |        57 |        69 |       134 |     17459 |
|                    Δ                     |     -1388 |     -1482 |     -1519 |     -1550 |     -1578 |     -1715 |     -1730 |     16825 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     16825 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1439 |      1536 |      1575 |      1606 |      1635 |      1785 |      1867 |       634 |
|                  jbird                   |        51 |        54 |        55 |        57 |        58 |        70 |       136 |     17459 |
|                    Δ                     |     -1388 |     -1482 |     -1520 |     -1549 |     -1577 |     -1715 |     -1731 |     16825 |
|              Improvement %               |        96 |        96 |        97 |        96 |        96 |        96 |        93 |     16825 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       696 |       652 |       636 |       623 |       612 |       561 |       536 |       634 |
|                  jbird                   |     20391 |     19231 |     18687 |     18223 |     17711 |     14471 |      7477 |     17459 |
|                    Δ                     |     19695 |     18579 |     18051 |     17600 |     17099 |     13910 |      6941 |     16825 |
|              Improvement %               |      2830 |      2850 |      2838 |      2825 |      2794 |      2480 |      1295 |     16825 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        46 |        59 |        73 |        82 |        87 |        87 |       634 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     17459 |
|                    Δ                     |         0 |       -14 |       -27 |       -41 |       -50 |       -55 |       -55 |     16825 |
|              Improvement %               |         0 |        30 |        46 |        56 |        61 |        63 |        63 |     16825 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       634 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     16825 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16825 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       634 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     16825 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16825 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       634 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     16825 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     16825 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       634 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17459 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     16825 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16825 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     47887 |     47940 |     47940 |     47940 |     47972 |     50856 |     51063 |       634 |
|                  jbird                   |      1561 |      1562 |      1562 |      1562 |      1562 |      1574 |      1773 |     17459 |
|                    Δ                     |    -46326 |    -46378 |    -46378 |    -46378 |    -46410 |    -49282 |    -49290 |     16825 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     16825 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       634 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     16825 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     16825 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       986 |      1040 |      1061 |      1080 |      1098 |      1176 |      1311 |       938 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        87 |     26403 |
|                    Δ                     |      -954 |     -1007 |     -1027 |     -1045 |     -1062 |     -1130 |     -1224 |     25465 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25465 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       987 |      1042 |      1063 |      1082 |      1100 |      1176 |      1313 |       938 |
|                  jbird                   |        34 |        35 |        35 |        37 |        38 |        48 |        90 |     26403 |
|                    Δ                     |      -953 |     -1007 |     -1028 |     -1045 |     -1062 |     -1128 |     -1223 |     25465 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25465 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1015 |       961 |       943 |       926 |       911 |       851 |       763 |       938 |
|                  jbird                   |     31128 |     30383 |     29631 |     28383 |     27631 |     21663 |     11538 |     26403 |
|                    Δ                     |     30113 |     29422 |     28688 |     27457 |     26720 |     20812 |     10775 |     25465 |
|              Improvement %               |      2967 |      3062 |      3042 |      2965 |      2933 |      2446 |      1412 |     25465 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        60 |        91 |       120 |       139 |       149 |       149 |       938 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     26403 |
|                    Δ                     |         0 |       -28 |       -59 |       -88 |      -107 |      -117 |      -117 |     25465 |
|              Improvement %               |         0 |        47 |        65 |        73 |        77 |        79 |        79 |     25465 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       938 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     25465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25465 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       938 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     25465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25465 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       938 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     25465 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     25465 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       938 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26403 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     25465 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     25465 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     29558 |     29573 |     29590 |     29606 |     29639 |     31326 |     31603 |       938 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       952 |      1017 |     26403 |
|                    Δ                     |    -28611 |    -28626 |    -28643 |    -28659 |    -28692 |    -30374 |    -30586 |     25465 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     25465 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       938 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     25465 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     25465 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     86792 |     91967 |     93631 |     96447 |    101183 |    122431 |   1127750 |     10067 |
|                  jbird                   |      7292 |      7543 |      7627 |      7875 |      8083 |     10047 |     43750 |     89326 |
|                    Δ                     |    -79500 |    -84424 |    -86004 |    -88572 |    -93100 |   -112384 |  -1084000 |     79259 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        96 |     79259 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88583 |     93759 |     95423 |     98303 |    103295 |    120447 |    318625 |     10067 |
|                  jbird                   |      8958 |      9215 |      9335 |      9631 |      9879 |     12503 |     40292 |     89326 |
|                    Δ                     |    -79625 |    -84544 |    -86088 |    -88672 |    -93416 |   -107944 |   -278333 |     79259 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        87 |     79259 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        12 |        11 |        11 |        10 |        10 |         8 |         1 |     10067 |
|                  jbird                   |       137 |       133 |       131 |       127 |       124 |       100 |        23 |     89326 |
|                    Δ                     |       125 |       122 |       120 |       117 |       114 |        92 |        22 |     79259 |
|              Improvement %               |      1042 |      1109 |      1091 |      1170 |      1140 |      1150 |      2200 |     79259 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |       188 |       357 |       518 |       616 |       672 |       678 |     10067 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     89326 |
|                    Δ                     |         0 |      -156 |      -325 |      -486 |      -584 |      -640 |      -646 |     79259 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     79259 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     10067 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     79259 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79259 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |     10067 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     79259 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79259 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |     10067 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     79259 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     79259 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |     10067 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89326 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     79259 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     79259 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2486 |      2505 |      2513 |      2521 |      2531 |      2570 |      2646 |     10067 |
|                  jbird                   |       203 |       203 |       204 |       204 |       204 |       208 |       244 |     89326 |
|                    Δ                     |     -2283 |     -2302 |     -2309 |     -2317 |     -2327 |     -2362 |     -2402 |     79259 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     79259 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     10067 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     79259 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     79259 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7520 |      7873 |      7959 |      8090 |      8212 |      9347 |      9710 |       125 |
|                  jbird                   |       629 |       644 |       655 |       670 |       687 |       735 |       836 |      1506 |
|                    Δ                     |     -6891 |     -7229 |     -7304 |     -7420 |     -7525 |     -8612 |     -8874 |      1381 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1381 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7519 |      7864 |      7959 |      8086 |      8208 |      9347 |      9713 |       125 |
|                  jbird                   |       630 |       646 |       657 |       671 |       688 |       737 |       839 |      1506 |
|                    Δ                     |     -6889 |     -7218 |     -7302 |     -7415 |     -7520 |     -8610 |     -8874 |      1381 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1381 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       133 |       127 |       126 |       124 |       122 |       107 |       103 |       125 |
|                  jbird                   |      1591 |      1554 |      1527 |      1494 |      1457 |      1361 |      1197 |      1506 |
|                    Δ                     |      1458 |      1427 |      1401 |      1370 |      1335 |      1254 |      1094 |      1381 |
|              Improvement %               |      1096 |      1124 |      1112 |      1105 |      1094 |      1172 |      1062 |      1381 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        60 |        86 |       112 |       128 |       136 |       137 |       125 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1506 |
|                    Δ                     |        -1 |       -27 |       -53 |       -79 |       -95 |      -103 |      -104 |      1381 |
|              Improvement %               |         3 |        45 |        62 |        71 |        74 |        76 |        76 |      1381 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       125 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1381 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1381 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       125 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1381 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1381 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       125 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1381 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1381 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       125 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1506 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1381 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1381 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       192 |       193 |       193 |       193 |       193 |       196 |       197 |       125 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1506 |
|                    Δ                     |      -176 |      -177 |      -177 |      -177 |      -177 |      -179 |      -180 |      1381 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        91 |        91 |      1381 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       125 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1381 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1381 |

<p>
</details>

