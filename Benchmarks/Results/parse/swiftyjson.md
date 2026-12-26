
## Comparing results between 'swiftyjson' and 'jbird'

```
Host 'Kepler.local' with 15 'arm64' processors with 24 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8453 |      8700 |      8913 |      9036 |      9167 |     10641 |     11196 |       112 |
|                  jbird                   |       883 |       917 |       934 |       962 |       976 |      1264 |      1515 |      1051 |
|                    Δ                     |     -7570 |     -7783 |     -7979 |     -8074 |     -8191 |     -9377 |     -9681 |       939 |
|              Improvement %               |        90 |        89 |        90 |        89 |        89 |        88 |        86 |       939 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8455 |      8700 |      8905 |      9036 |      9175 |     10658 |     11202 |       112 |
|                  jbird                   |       885 |       919 |       936 |       963 |       976 |      1271 |      1520 |      1051 |
|                    Δ                     |     -7570 |     -7781 |     -7969 |     -8073 |     -8199 |     -9387 |     -9682 |       939 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        88 |        86 |       939 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       118 |       115 |       112 |       110 |       109 |        94 |        89 |       112 |
|                  jbird                   |      1132 |      1091 |      1070 |      1039 |      1025 |       792 |       660 |      1051 |
|                    Δ                     |      1014 |       976 |       958 |       929 |       916 |       698 |       571 |       939 |
|              Improvement %               |       859 |       849 |       855 |       845 |       840 |       743 |       642 |       939 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        84 |       133 |       183 |       213 |       228 |       231 |       112 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      1051 |
|                    Δ                     |         0 |       -48 |       -97 |      -147 |      -177 |      -192 |      -195 |       939 |
|              Improvement %               |         0 |        57 |        73 |        80 |        83 |        84 |        84 |       939 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       939 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       939 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       939 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       939 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       112 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1051 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       939 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       939 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       112 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1051 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       939 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       939 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       249 |       249 |       249 |       249 |       249 |       253 |       253 |       112 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1051 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -227 |      -227 |       939 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       939 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       112 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1051 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       939 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       939 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9033 |      9126 |      9191 |      9257 |      9331 |      9740 |      9800 |       109 |
|                  jbird                   |       989 |      1013 |      1038 |      1066 |      1096 |      1152 |      1166 |       955 |
|                    Δ                     |     -8044 |     -8113 |     -8153 |     -8191 |     -8235 |     -8588 |     -8634 |       846 |
|              Improvement %               |        89 |        89 |        89 |        88 |        88 |        88 |        88 |       846 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9030 |      9126 |      9183 |      9257 |      9331 |      9740 |      9803 |       109 |
|                  jbird                   |       990 |      1015 |      1039 |      1066 |      1097 |      1154 |      1173 |       955 |
|                    Δ                     |     -8040 |     -8111 |     -8144 |     -8191 |     -8234 |     -8586 |     -8630 |       846 |
|              Improvement %               |        89 |        89 |        89 |        88 |        88 |        88 |        88 |       846 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       111 |       110 |       109 |       108 |       107 |       103 |       102 |       109 |
|                  jbird                   |      1012 |       987 |       964 |       939 |       913 |       868 |       858 |       955 |
|                    Δ                     |       901 |       877 |       855 |       831 |       806 |       765 |       756 |       846 |
|              Improvement %               |       812 |       797 |       784 |       769 |       753 |       743 |       741 |       846 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        86 |       133 |       180 |       207 |       225 |       225 |       109 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       955 |
|                    Δ                     |         0 |       -50 |       -97 |      -144 |      -171 |      -189 |      -189 |       846 |
|              Improvement %               |         0 |        58 |        73 |        80 |        83 |        84 |        84 |       846 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       846 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       846 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       846 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       846 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       109 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       846 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       846 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       109 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       846 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       846 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       253 |       253 |       253 |       253 |       254 |       257 |       257 |       109 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       955 |
|                    Δ                     |      -226 |      -226 |      -226 |      -226 |      -227 |      -230 |      -230 |       846 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       846 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       109 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       846 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       846 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2061 |      2146 |      2195 |      2232 |      2261 |      2304 |      8653 |       453 |
|                  jbird                   |       226 |       232 |       236 |       241 |       245 |       265 |       289 |      4159 |
|                    Δ                     |     -1835 |     -1914 |     -1959 |     -1991 |     -2016 |     -2039 |     -8364 |      3706 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        97 |      3706 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2063 |      2148 |      2195 |      2234 |      2263 |      2306 |      2322 |       453 |
|                  jbird                   |       228 |       233 |       237 |       243 |       247 |       261 |       285 |      4159 |
|                    Δ                     |     -1835 |     -1915 |     -1958 |     -1991 |     -2016 |     -2045 |     -2037 |      3706 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      3706 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       485 |       466 |       456 |       448 |       443 |       434 |       116 |       453 |
|                  jbird                   |      4419 |      4323 |      4247 |      4155 |      4079 |      3775 |      3461 |      4159 |
|                    Δ                     |      3934 |      3857 |      3791 |      3707 |      3636 |      3341 |      3345 |      3706 |
|              Improvement %               |       811 |       828 |       831 |       827 |       821 |       770 |      2884 |      3706 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        84 |       132 |       184 |       212 |       229 |       233 |       453 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4159 |
|                    Δ                     |         0 |       -50 |       -98 |      -150 |      -178 |      -195 |      -199 |      3706 |
|              Improvement %               |         0 |        60 |        74 |        82 |        84 |        85 |        85 |      3706 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       453 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3706 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3706 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       453 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3706 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3706 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       453 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3706 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3706 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       453 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3706 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3706 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61588 |     61637 |     61669 |     61669 |     61735 |     62587 |     63588 |       453 |
|                  jbird                   |      6538 |      6541 |      6541 |      6541 |      6541 |      6558 |      6576 |      4159 |
|                    Δ                     |    -55050 |    -55096 |    -55128 |    -55128 |    -55194 |    -56029 |    -57012 |      3706 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      3706 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       453 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3706 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3706 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2097 |      2210 |      2269 |      2322 |      2384 |      2466 |      2832 |       440 |
|                  jbird                   |       249 |       256 |       261 |       264 |       268 |       293 |       307 |      3778 |
|                    Δ                     |     -1848 |     -1954 |     -2008 |     -2058 |     -2116 |     -2173 |     -2525 |      3338 |
|              Improvement %               |        88 |        88 |        88 |        89 |        89 |        88 |        89 |      3338 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2099 |      2212 |      2271 |      2320 |      2382 |      2462 |      2835 |       440 |
|                  jbird                   |       250 |       257 |       263 |       265 |       270 |       287 |       303 |      3778 |
|                    Δ                     |     -1849 |     -1955 |     -2008 |     -2055 |     -2112 |     -2175 |     -2532 |      3338 |
|              Improvement %               |        88 |        88 |        88 |        89 |        89 |        88 |        89 |      3338 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       477 |       453 |       441 |       431 |       420 |       406 |       353 |       440 |
|                  jbird                   |      4020 |      3913 |      3831 |      3793 |      3733 |      3411 |      3256 |      3778 |
|                    Δ                     |      3543 |      3460 |      3390 |      3362 |      3313 |      3005 |      2903 |      3338 |
|              Improvement %               |       743 |       764 |       769 |       780 |       789 |       740 |       822 |      3338 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        81 |       130 |       179 |       207 |       226 |       226 |       440 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3778 |
|                    Δ                     |         0 |       -47 |       -96 |      -145 |      -173 |      -192 |      -192 |      3338 |
|              Improvement %               |         0 |        58 |        74 |        81 |        84 |        85 |        85 |      3338 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       440 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3338 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       440 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3338 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       440 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3338 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3338 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       440 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3778 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3338 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3338 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62020 |     62063 |     62095 |     62128 |     62128 |     65176 |     65203 |       440 |
|                  jbird                   |      6850 |      6853 |      6853 |      6853 |      6853 |      6869 |      6888 |      3778 |
|                    Δ                     |    -55170 |    -55210 |    -55242 |    -55275 |    -55275 |    -58307 |    -58315 |      3338 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      3338 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       440 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3338 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3338 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4185 |      4338 |      4403 |      4489 |      4592 |      4973 |      5874 |       226 |
|                  jbird                   |       454 |       471 |       477 |       483 |       490 |       515 |       592 |      2077 |
|                    Δ                     |     -3731 |     -3867 |     -3926 |     -4006 |     -4102 |     -4458 |     -5282 |      1851 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      1851 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4179 |      4342 |      4403 |      4489 |      4588 |      4964 |      5482 |       226 |
|                  jbird                   |       456 |       473 |       478 |       485 |       492 |       513 |       594 |      2077 |
|                    Δ                     |     -3723 |     -3869 |     -3925 |     -4004 |     -4096 |     -4451 |     -4888 |      1851 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      1851 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       239 |       231 |       227 |       223 |       218 |       201 |       170 |       226 |
|                  jbird                   |      2202 |      2123 |      2099 |      2071 |      2040 |      1942 |      1688 |      2077 |
|                    Δ                     |      1963 |      1892 |      1872 |      1848 |      1822 |      1741 |      1518 |      1851 |
|              Improvement %               |       821 |       819 |       825 |       829 |       836 |       866 |       893 |      1851 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        82 |       134 |       182 |       212 |       230 |       230 |       226 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2077 |
|                    Δ                     |        -1 |       -47 |       -99 |      -147 |      -177 |      -195 |      -195 |      1851 |
|              Improvement %               |         3 |        57 |        74 |        81 |        83 |        85 |        85 |      1851 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       226 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1851 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1851 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       226 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1851 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1851 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       226 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1851 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1851 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       226 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2077 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1851 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1851 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       123 |       123 |       123 |       124 |       124 |       130 |       130 |       226 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2077 |
|                    Δ                     |      -110 |      -110 |      -110 |      -111 |      -111 |      -117 |      -117 |      1851 |
|              Improvement %               |        89 |        89 |        89 |        90 |        90 |        90 |        90 |      1851 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       226 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1851 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1851 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4160 |      4301 |      4370 |      4444 |      4522 |      4592 |      4736 |       229 |
|                  jbird                   |       495 |       522 |       528 |       534 |       542 |       566 |       627 |      1885 |
|                    Δ                     |     -3665 |     -3779 |     -3842 |     -3910 |     -3980 |     -4026 |     -4109 |      1656 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |      1656 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4161 |      4301 |      4375 |      4444 |      4526 |      4596 |      4743 |       229 |
|                  jbird                   |       496 |       524 |       529 |       535 |       544 |       561 |       625 |      1885 |
|                    Δ                     |     -3665 |     -3777 |     -3846 |     -3909 |     -3982 |     -4035 |     -4118 |      1656 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |      1656 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       240 |       233 |       229 |       225 |       221 |       218 |       211 |       229 |
|                  jbird                   |      2021 |      1917 |      1895 |      1875 |      1846 |      1766 |      1595 |      1885 |
|                    Δ                     |      1781 |      1684 |      1666 |      1650 |      1625 |      1548 |      1384 |      1656 |
|              Improvement %               |       742 |       723 |       728 |       733 |       735 |       710 |       656 |      1656 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        83 |       136 |       185 |       215 |       233 |       235 |       229 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1885 |
|                    Δ                     |        -1 |       -48 |      -101 |      -150 |      -180 |      -198 |      -200 |      1656 |
|              Improvement %               |         3 |        58 |        74 |        81 |        84 |        85 |        85 |      1656 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       229 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1656 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1656 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       229 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1656 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1656 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       229 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1656 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1656 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       229 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1885 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1656 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1656 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       124 |       124 |       124 |       124 |       124 |       130 |       130 |       229 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1885 |
|                    Δ                     |      -110 |      -110 |      -110 |      -110 |      -110 |      -116 |      -116 |      1656 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1656 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       229 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1656 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1656 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43562 |     43778 |     44138 |     44466 |     44597 |     44759 |     44759 |        23 |
|                  jbird                   |      4472 |      4592 |      4657 |      4817 |      4968 |      5108 |      5159 |       212 |
|                    Δ                     |    -39090 |    -39186 |    -39481 |    -39649 |    -39629 |    -39651 |    -39600 |       189 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        88 |       189 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43555 |     43745 |     44106 |     44433 |     44564 |     44743 |     44743 |        23 |
|                  jbird                   |      4474 |      4588 |      4653 |      4821 |      4977 |      5100 |      5160 |       212 |
|                    Δ                     |    -39081 |    -39157 |    -39453 |    -39612 |    -39587 |    -39643 |    -39583 |       189 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        88 |       189 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       224 |       218 |       215 |       208 |       201 |       196 |       194 |       212 |
|                    Δ                     |       201 |       195 |       192 |       186 |       179 |       174 |       172 |       189 |
|              Improvement %               |       874 |       848 |       835 |       845 |       814 |       791 |       782 |       189 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        59 |       103 |       155 |       207 |       233 |       251 |       251 |        23 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       212 |
|                    Δ                     |       -13 |       -55 |      -107 |      -159 |      -185 |      -203 |      -203 |       189 |
|              Improvement %               |        22 |        53 |        69 |        77 |        79 |        81 |        81 |       189 |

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
|                swiftyjson                |      1231 |      1232 |      1232 |      1232 |      1232 |      1233 |      1233 |        23 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       130 |       131 |       212 |
|                    Δ                     |     -1101 |     -1102 |     -1102 |     -1102 |     -1102 |     -1103 |     -1102 |       189 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       189 |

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
|                swiftyjson                |     45159 |     45974 |     46268 |     46891 |     47317 |     47590 |     47590 |        22 |
|                  jbird                   |      5037 |      5145 |      5210 |      5284 |      5374 |      5423 |      5452 |       192 |
|                    Δ                     |    -40122 |    -40829 |    -41058 |    -41607 |    -41943 |    -42167 |    -42138 |       170 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       170 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45147 |     45941 |     46268 |     46858 |     47317 |     47573 |     47573 |        22 |
|                  jbird                   |      5038 |      5140 |      5210 |      5276 |      5370 |      5419 |      5455 |       192 |
|                    Δ                     |    -40109 |    -40801 |    -41058 |    -41582 |    -41947 |    -42154 |    -42118 |       170 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       170 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        21 |        21 |        21 |        21 |        22 |
|                  jbird                   |       199 |       194 |       192 |       189 |       186 |       184 |       183 |       192 |
|                    Δ                     |       177 |       172 |       170 |       168 |       165 |       163 |       162 |       170 |
|              Improvement %               |       805 |       782 |       773 |       800 |       786 |       776 |       771 |       170 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        60 |       103 |       147 |       199 |       225 |       242 |       242 |        22 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       192 |
|                    Δ                     |       -14 |       -55 |       -99 |      -151 |      -177 |      -194 |      -194 |       170 |
|              Improvement %               |        23 |        53 |        67 |        76 |        79 |        80 |        80 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       170 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       170 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       192 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       170 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       170 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1247 |      1248 |      1248 |      1249 |      1249 |      1249 |      1249 |        22 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       136 |       137 |       192 |
|                    Δ                     |     -1111 |     -1112 |     -1112 |     -1113 |     -1113 |     -1113 |     -1112 |       170 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       170 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       170 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       170 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       541 |       562 |       574 |       587 |       597 |       622 |       714 |      1728 |
|                  jbird                   |        59 |        60 |        62 |        63 |        65 |        81 |       109 |     15295 |
|                    Δ                     |      -482 |      -502 |      -512 |      -524 |      -532 |      -541 |      -605 |     13567 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        85 |     13567 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       542 |       564 |       576 |       588 |       597 |       623 |       708 |      1728 |
|                  jbird                   |        60 |        61 |        63 |        65 |        66 |        82 |       103 |     15295 |
|                    Δ                     |      -482 |      -503 |      -513 |      -523 |      -531 |      -541 |      -605 |     13567 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        85 |     13567 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1849 |      1780 |      1742 |      1705 |      1676 |      1610 |      1400 |      1728 |
|                  jbird                   |     17058 |     16703 |     16223 |     15831 |     15511 |     12391 |      9178 |     15295 |
|                    Δ                     |     15209 |     14923 |     14481 |     14126 |     13835 |     10781 |      7778 |     13567 |
|              Improvement %               |       823 |       838 |       831 |       829 |       825 |       670 |       556 |     13567 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        81 |       132 |       184 |       215 |       232 |       232 |      1728 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     15295 |
|                    Δ                     |         0 |       -48 |       -99 |      -151 |      -182 |      -199 |      -199 |     13567 |
|              Improvement %               |         0 |        59 |        75 |        82 |        85 |        86 |        86 |     13567 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1728 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13567 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13567 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1728 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13567 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13567 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1728 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13567 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13567 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1728 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15295 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13567 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13567 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15609 |     15639 |     15647 |     15663 |     15679 |     16417 |     16476 |      1728 |
|                  jbird                   |      1663 |      1664 |      1664 |      1664 |      1664 |      1678 |      1721 |     15295 |
|                    Δ                     |    -13946 |    -13975 |    -13983 |    -13999 |    -14015 |    -14739 |    -14755 |     13567 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     13567 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1728 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13567 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13567 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       537 |       559 |       570 |       585 |       595 |       640 |       718 |      1737 |
|                  jbird                   |        64 |        66 |        67 |        71 |        72 |        80 |       107 |     13965 |
|                    Δ                     |      -473 |      -493 |      -503 |      -514 |      -523 |      -560 |      -611 |     12228 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        85 |     12228 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       538 |       561 |       572 |       586 |       596 |       639 |       713 |      1737 |
|                  jbird                   |        65 |        67 |        68 |        72 |        74 |        83 |       109 |     13965 |
|                    Δ                     |      -473 |      -494 |      -504 |      -514 |      -522 |      -556 |      -604 |     12228 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        85 |     12228 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1863 |      1791 |      1753 |      1711 |      1681 |      1564 |      1393 |      1737 |
|                  jbird                   |     15738 |     15255 |     14959 |     14127 |     13815 |     12487 |      9320 |     13965 |
|                    Δ                     |     13875 |     13464 |     13206 |     12416 |     12134 |     10923 |      7927 |     12228 |
|              Improvement %               |       745 |       752 |       753 |       726 |       722 |       698 |       569 |     12228 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        82 |       134 |       184 |       214 |       233 |       236 |      1737 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     13965 |
|                    Δ                     |         0 |       -49 |      -101 |      -151 |      -181 |      -200 |      -203 |     12228 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |     12228 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1737 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12228 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12228 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1737 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12228 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12228 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1737 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12228 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12228 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1737 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13965 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12228 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12228 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15532 |     15565 |     15573 |     15589 |     15606 |     16343 |     16396 |      1737 |
|                  jbird                   |      1741 |      1742 |      1742 |      1742 |      1742 |      1757 |      1765 |     13965 |
|                    Δ                     |    -13791 |    -13823 |    -13831 |    -13847 |    -13864 |    -14586 |    -14631 |     12228 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     12228 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1737 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12228 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12228 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2300 |      2445 |      2486 |      2542 |      2583 |      2857 |      2928 |       401 |
|                  jbird                   |        61 |        62 |        64 |        67 |        68 |        76 |       119 |     14697 |
|                    Δ                     |     -2239 |     -2383 |     -2422 |     -2475 |     -2515 |     -2781 |     -2809 |     14296 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     14296 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2302 |      2445 |      2488 |      2544 |      2585 |      2859 |      2922 |       401 |
|                  jbird                   |        63 |        64 |        66 |        68 |        70 |        78 |       122 |     14697 |
|                    Δ                     |     -2239 |     -2381 |     -2422 |     -2476 |     -2515 |     -2781 |     -2800 |     14296 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     14296 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       435 |       409 |       402 |       394 |       387 |       350 |       341 |       401 |
|                  jbird                   |     16304 |     16039 |     15551 |     15023 |     14679 |     13143 |      8424 |     14697 |
|                    Δ                     |     15869 |     15630 |     15149 |     14629 |     14292 |     12793 |      8083 |     14296 |
|              Improvement %               |      3648 |      3822 |      3768 |      3713 |      3693 |      3655 |      2370 |     14296 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        42 |        50 |        59 |        64 |        67 |        67 |       401 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14697 |
|                    Δ                     |         0 |        -8 |       -16 |       -25 |       -30 |       -33 |       -33 |     14296 |
|              Improvement %               |         0 |        19 |        32 |        42 |        47 |        49 |        49 |     14296 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       401 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     14296 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14296 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       401 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     14296 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14296 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       401 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     14296 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     14296 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       401 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14697 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     14296 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     14296 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     78416 |     78512 |     78512 |     78512 |     78512 |     83362 |     83589 |       401 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1963 |      2288 |     14697 |
|                    Δ                     |    -76462 |    -76557 |    -76557 |    -76557 |    -76557 |    -81399 |    -81301 |     14296 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |     14296 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       401 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     14296 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14296 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56368 |     56558 |     56689 |     56984 |     57770 |     58504 |     58504 |        18 |
|                  jbird                   |      3256 |      3355 |      3420 |      3527 |      3627 |      3895 |      3917 |       289 |
|                    Δ                     |    -53112 |    -53203 |    -53269 |    -53457 |    -54143 |    -54609 |    -54587 |       271 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       271 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56337 |     56525 |     56656 |     56951 |     57737 |     58478 |     58478 |        18 |
|                  jbird                   |      3257 |      3357 |      3418 |      3529 |      3629 |      3891 |      3923 |       289 |
|                    Δ                     |    -53080 |    -53168 |    -53238 |    -53422 |    -54108 |    -54587 |    -54555 |       271 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       271 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        18 |        18 |        18 |        18 |        17 |        17 |        17 |        18 |
|                  jbird                   |       307 |       298 |       292 |       284 |       276 |       257 |       255 |       289 |
|                    Δ                     |       289 |       280 |       274 |       266 |       259 |       240 |       238 |       271 |
|              Improvement %               |      1606 |      1556 |      1522 |      1478 |      1524 |      1412 |      1400 |       271 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        59 |        94 |       128 |       171 |       197 |       205 |       205 |        18 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       289 |
|                    Δ                     |       -20 |       -53 |       -87 |      -130 |      -156 |      -164 |      -164 |       271 |
|              Improvement %               |        34 |        56 |        68 |        76 |        79 |        80 |        80 |       271 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       271 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       271 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       271 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       271 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       289 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       271 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       271 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        18 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       289 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       271 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       271 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1712 |      1712 |      1713 |      1713 |      1714 |      1715 |      1715 |        18 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       120 |       289 |
|                    Δ                     |     -1592 |     -1592 |     -1593 |     -1593 |     -1594 |     -1595 |     -1595 |       271 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       271 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       289 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       271 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       271 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       136 |       139 |       141 |       146 |       150 |       169 |       187 |      6830 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        28 |       858 |     39958 |
|                    Δ                     |      -116 |      -118 |      -120 |      -124 |      -127 |      -141 |       671 |     33128 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        83 |      -359 |     33128 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       138 |       141 |       143 |       147 |       151 |       163 |       185 |      6830 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        30 |       127 |     39958 |
|                    Δ                     |      -116 |      -119 |      -120 |      -123 |      -127 |      -133 |       -58 |     33128 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        82 |        31 |     33128 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7342 |      7183 |      7083 |      6871 |      6683 |      5935 |      5344 |      6830 |
|                  jbird                   |     49179 |     47935 |     47071 |     45375 |     44127 |     35743 |      1166 |     39958 |
|                    Δ                     |     41837 |     40752 |     39988 |     38504 |     37444 |     29808 |     -4178 |     33128 |
|              Improvement %               |       570 |       567 |       565 |       560 |       560 |       502 |       -78 |     33128 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        45 |        58 |        71 |        78 |        83 |        83 |      6830 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     39958 |
|                    Δ                     |         0 |       -12 |       -25 |       -38 |       -45 |       -50 |       -50 |     33128 |
|              Improvement %               |         0 |        27 |        43 |        54 |        58 |        60 |        60 |     33128 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     33128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33128 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     33128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33128 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6830 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     33128 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     33128 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6830 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39958 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     33128 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     33128 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3062 |      3064 |      3064 |      3072 |      3072 |      3176 |      3193 |      6830 |
|                  jbird                   |       572 |       573 |       573 |       573 |       573 |       583 |       666 |     39958 |
|                    Δ                     |     -2490 |     -2491 |     -2491 |     -2499 |     -2499 |     -2593 |     -2527 |     33128 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        82 |        79 |     33128 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6830 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     33128 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     33128 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8088 |      8208 |      8266 |      8405 |      8593 |      9290 |      9469 |       120 |
|                  jbird                   |      1166 |      1200 |      1215 |      1248 |      1299 |      1497 |      3137 |       805 |
|                    Δ                     |     -6922 |     -7008 |     -7051 |     -7157 |     -7294 |     -7793 |     -6332 |       685 |
|              Improvement %               |        86 |        85 |        85 |        85 |        85 |        84 |        67 |       685 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8095 |      8204 |      8274 |      8397 |      8602 |      9298 |      9472 |       120 |
|                  jbird                   |      1168 |      1202 |      1217 |      1249 |      1300 |      1490 |      2235 |       805 |
|                    Δ                     |     -6927 |     -7002 |     -7057 |     -7148 |     -7302 |     -7808 |     -7237 |       685 |
|              Improvement %               |        86 |        85 |        85 |        85 |        85 |        84 |        76 |       685 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       124 |       122 |       121 |       119 |       116 |       108 |       106 |       120 |
|                  jbird                   |       857 |       834 |       823 |       801 |       770 |       668 |       319 |       805 |
|                    Δ                     |       733 |       712 |       702 |       682 |       654 |       560 |       213 |       685 |
|              Improvement %               |       591 |       584 |       580 |       573 |       564 |       519 |       201 |       685 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        70 |       102 |       136 |       156 |       167 |       169 |       120 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       805 |
|                    Δ                     |         0 |       -32 |       -64 |       -98 |      -118 |      -129 |      -131 |       685 |
|              Improvement %               |         0 |        46 |        63 |        72 |        76 |        77 |        78 |       685 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    877408 |    877567 |    877567 |    877567 |    877567 |    877567 |    877568 |       120 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |   -877408 |   -877567 |   -877567 |   -877567 |   -877567 |   -877567 |   -877568 |       685 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       685 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9368 |      9370 |      9370 |      9370 |      9370 |      9370 |      9370 |       120 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |     -9368 |     -9370 |     -9370 |     -9370 |     -9370 |     -9370 |     -9370 |       685 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       685 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14422 |     14423 |     14423 |     14423 |     14423 |     14423 |     14424 |       120 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |     -8765 |     -8766 |     -8766 |     -8766 |     -8766 |     -8766 |     -8767 |       685 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |       685 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4740 |      4740 |      4740 |      4740 |      4740 |      4740 |      4740 |       120 |
|                  jbird                   |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |       805 |
|                    Δ                     |      -919 |      -919 |      -919 |      -919 |      -919 |      -919 |      -919 |       685 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       685 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       226 |       226 |       226 |       226 |       226 |       237 |       238 |       120 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       805 |
|                    Δ                     |      -199 |      -199 |      -199 |      -199 |      -199 |      -210 |      -210 |       685 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        89 |        88 |       685 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5054 |      5054 |      5054 |      5054 |      5054 |      5054 |      5054 |       120 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |       603 |       603 |       603 |       603 |       603 |       603 |       603 |       685 |
|              Improvement %               |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       685 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2731 |      2867 |      2912 |      2970 |      3023 |      3097 |      3222 |       342 |
|                  jbird                   |       323 |       329 |       337 |       346 |       354 |       437 |       543 |      2900 |
|                    Δ                     |     -2408 |     -2538 |     -2575 |     -2624 |     -2669 |     -2660 |     -2679 |      2558 |
|              Improvement %               |        88 |        89 |        88 |        88 |        88 |        86 |        83 |      2558 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2736 |      2867 |      2910 |      2968 |      3025 |      3088 |      3215 |       342 |
|                  jbird                   |       324 |       331 |       339 |       347 |       355 |       437 |       545 |      2900 |
|                    Δ                     |     -2412 |     -2536 |     -2571 |     -2621 |     -2670 |     -2651 |     -2670 |      2558 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        86 |        83 |      2558 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       366 |       349 |       343 |       337 |       331 |       323 |       310 |       342 |
|                  jbird                   |      3099 |      3037 |      2967 |      2895 |      2825 |      2287 |      1840 |      2900 |
|                    Δ                     |      2733 |      2688 |      2624 |      2558 |      2494 |      1964 |      1530 |      2558 |
|              Improvement %               |       747 |       770 |       765 |       759 |       753 |       608 |       494 |      2558 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        57 |        80 |       104 |       118 |       127 |       128 |       342 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      2900 |
|                    Δ                     |         0 |       -24 |       -47 |       -71 |       -85 |       -94 |       -95 |      2558 |
|              Improvement %               |         0 |        42 |        59 |        68 |        72 |        74 |        74 |      2558 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |       342 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      2558 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2558 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1443 |       342 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1443 |      2558 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2558 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     22228 |     22231 |     22231 |     22231 |     22231 |     22231 |     22231 |       342 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |    -21313 |    -21316 |    -21316 |    -21316 |    -21316 |    -21316 |    -21316 |      2558 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2558 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1128 |      1128 |      1128 |      1128 |      1128 |      1128 |      1132 |       342 |
|                  jbird                   |       278 |       278 |       278 |       278 |       278 |       278 |       278 |      2900 |
|                    Δ                     |      -850 |      -850 |      -850 |      -850 |      -850 |      -850 |      -854 |      2558 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      2558 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     70429 |     70517 |     70517 |     70517 |     70582 |     71041 |     71090 |       342 |
|                  jbird                   |      7508 |      7512 |      7512 |      7512 |      7512 |      7528 |      7567 |      2900 |
|                    Δ                     |    -62921 |    -63005 |    -63005 |    -63005 |    -63070 |    -63513 |    -63523 |      2558 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      2558 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     20788 |     20788 |     20788 |     20788 |     20788 |     20788 |     20788 |       342 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |    -19873 |    -19873 |    -19873 |    -19873 |    -19873 |    -19873 |    -19873 |      2558 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2558 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10421 |     10527 |     10682 |     10781 |     10871 |     12772 |     12772 |        94 |
|                  jbird                   |      1393 |      1419 |      1432 |      1449 |      1461 |      1503 |      1600 |       695 |
|                    Δ                     |     -9028 |     -9108 |     -9250 |     -9332 |     -9410 |    -11269 |    -11172 |       601 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        88 |        87 |       601 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10428 |     10527 |     10674 |     10789 |     10871 |     12767 |     12767 |        94 |
|                  jbird                   |      1394 |      1421 |      1433 |      1449 |      1462 |      1506 |      1603 |       695 |
|                    Δ                     |     -9034 |     -9106 |     -9241 |     -9340 |     -9409 |    -11261 |    -11164 |       601 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        88 |        87 |       601 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        96 |        95 |        94 |        93 |        92 |        78 |        78 |        94 |
|                  jbird                   |       718 |       705 |       699 |       690 |       684 |       665 |       625 |       695 |
|                    Δ                     |       622 |       610 |       605 |       597 |       592 |       587 |       547 |       601 |
|              Improvement %               |       648 |       642 |       644 |       642 |       643 |       753 |       701 |       601 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        61 |        86 |       111 |       125 |       135 |       135 |        94 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       695 |
|                    Δ                     |         0 |       -25 |       -50 |       -75 |       -89 |       -99 |       -99 |       601 |
|              Improvement %               |         0 |        41 |        58 |        68 |        71 |        73 |        73 |       601 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    830672 |    830800 |    830800 |    830800 |    830800 |    830800 |    830800 |        94 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |   -830672 |   -830800 |   -830800 |   -830800 |   -830800 |   -830800 |   -830800 |       601 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       601 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9291 |      9292 |      9292 |      9292 |      9292 |      9292 |      9292 |        94 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |     -9291 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |       601 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       601 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15401 |     15402 |     15402 |     15402 |     15402 |     15402 |     15402 |        94 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |     -7838 |     -7839 |     -7839 |     -7839 |     -7839 |     -7839 |     -7839 |       601 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       601 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4959 |      4959 |      4959 |      4959 |      4959 |      4959 |      4959 |        94 |
|                  jbird                   |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |       695 |
|                    Δ                     |     -2594 |     -2594 |     -2594 |     -2594 |     -2594 |     -2594 |     -2594 |       601 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |       601 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       262 |       262 |       262 |       262 |       262 |       276 |       276 |        94 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       695 |
|                    Δ                     |      -232 |      -232 |      -232 |      -232 |      -232 |      -246 |      -246 |       601 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       601 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6110 |      6110 |      6110 |      6110 |      6110 |      6110 |      6110 |        94 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |      1453 |      1453 |      1453 |      1453 |      1453 |      1453 |      1453 |       601 |
|              Improvement %               |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       601 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1526 |      1594 |      1631 |      1662 |      1696 |      1769 |      1821 |       611 |
|                  jbird                   |        51 |        55 |        56 |        56 |        56 |        63 |        92 |     17007 |
|                    Δ                     |     -1475 |     -1539 |     -1575 |     -1606 |     -1640 |     -1706 |     -1729 |     16396 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        95 |     16396 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1528 |      1596 |      1631 |      1663 |      1693 |      1772 |      1823 |       611 |
|                  jbird                   |        53 |        56 |        57 |        58 |        58 |        65 |        96 |     17007 |
|                    Δ                     |     -1475 |     -1540 |     -1574 |     -1605 |     -1635 |     -1707 |     -1727 |     16396 |
|              Improvement %               |        97 |        96 |        97 |        97 |        97 |        96 |        95 |     16396 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       655 |       628 |       613 |       602 |       590 |       565 |       549 |       611 |
|                  jbird                   |     19465 |     18335 |     18031 |     17807 |     17727 |     15783 |     10816 |     17007 |
|                    Δ                     |     18810 |     17707 |     17418 |     17205 |     17137 |     15218 |     10267 |     16396 |
|              Improvement %               |      2872 |      2820 |      2841 |      2858 |      2905 |      2693 |      1870 |     16396 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        46 |        61 |        74 |        82 |        87 |        87 |       611 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     17007 |
|                    Δ                     |         0 |       -12 |       -27 |       -40 |       -48 |       -53 |       -53 |     16396 |
|              Improvement %               |         0 |        26 |        44 |        54 |        59 |        61 |        61 |     16396 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       611 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     16396 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16396 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       611 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     16396 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16396 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       611 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     16396 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     16396 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       611 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17007 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     16396 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16396 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     47456 |     47481 |     47514 |     47514 |     47514 |     50364 |     50550 |       611 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1563 |      1732 |     17007 |
|                    Δ                     |    -45894 |    -45918 |    -45951 |    -45951 |    -45951 |    -48801 |    -48818 |     16396 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     16396 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       611 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     16396 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     16396 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1028 |      1057 |      1085 |      1107 |      1128 |      1245 |      1312 |       915 |
|                  jbird                   |        32 |        35 |        36 |        37 |        40 |        43 |        87 |     25434 |
|                    Δ                     |      -996 |     -1022 |     -1049 |     -1070 |     -1088 |     -1202 |     -1225 |     24519 |
|              Improvement %               |        97 |        97 |        97 |        97 |        96 |        97 |        93 |     24519 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1029 |      1059 |      1086 |      1107 |      1127 |      1236 |      1314 |       915 |
|                  jbird                   |        34 |        36 |        37 |        39 |        41 |        45 |        88 |     25434 |
|                    Δ                     |      -995 |     -1023 |     -1049 |     -1068 |     -1086 |     -1191 |     -1226 |     24519 |
|              Improvement %               |        97 |        97 |        97 |        96 |        96 |        96 |        93 |     24519 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       973 |       947 |       922 |       903 |       887 |       803 |       762 |       915 |
|                  jbird                   |     30849 |     28927 |     28143 |     26975 |     25327 |     23279 |     11533 |     25434 |
|                    Δ                     |     29876 |     27980 |     27221 |     26072 |     24440 |     22476 |     10771 |     24519 |
|              Improvement %               |      3071 |      2955 |      2952 |      2887 |      2755 |      2799 |      1414 |     24519 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        62 |        90 |       120 |       138 |       148 |       150 |       915 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     25434 |
|                    Δ                     |         0 |       -29 |       -57 |       -87 |      -105 |      -115 |      -117 |     24519 |
|              Improvement %               |         0 |        47 |        63 |        72 |        76 |        78 |        78 |     24519 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       915 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     24519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24519 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       915 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     24519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24519 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       915 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     24519 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     24519 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       915 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25434 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     24519 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     24519 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     29879 |     29901 |     29901 |     29917 |     29934 |     31539 |     31620 |       915 |
|                  jbird                   |       947 |       947 |       947 |       947 |       948 |       948 |      1036 |     25434 |
|                    Δ                     |    -28932 |    -28954 |    -28954 |    -28970 |    -28986 |    -30591 |    -30584 |     24519 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     24519 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       915 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     24519 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     24519 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21166 |     21887 |     22591 |     23343 |     24223 |     27583 |     58417 |     38049 |
|                  jbird                   |      4833 |      5167 |      5375 |      5543 |      5711 |      6167 |     33542 |    117285 |
|                    Δ                     |    -16333 |    -16720 |    -17216 |    -17800 |    -18512 |    -21416 |    -24875 |     79236 |
|              Improvement %               |        77 |        76 |        76 |        76 |        76 |        78 |        43 |     79236 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     22750 |     23551 |     24303 |     25087 |     26047 |     30047 |     57167 |     38049 |
|                  jbird                   |      6375 |      6751 |      6959 |      7167 |      7375 |      8003 |     22583 |    117285 |
|                    Δ                     |    -16375 |    -16800 |    -17344 |    -17920 |    -18672 |    -22044 |    -34584 |     79236 |
|              Improvement %               |        72 |        71 |        71 |        71 |        72 |        73 |        60 |     79236 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        47 |        46 |        44 |        43 |        41 |        36 |        17 |     38049 |
|                  jbird                   |       207 |       194 |       186 |       180 |       175 |       162 |        30 |    117285 |
|                    Δ                     |       160 |       148 |       142 |       137 |       134 |       126 |        13 |     79236 |
|              Improvement %               |       340 |       322 |       323 |       319 |       327 |       350 |        76 |     79236 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        54 |        77 |       100 |       113 |       120 |       121 |     38049 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    117285 |
|                    Δ                     |         0 |       -21 |       -44 |       -67 |       -80 |       -87 |       -88 |     79236 |
|              Improvement %               |         0 |        39 |        57 |        67 |        71 |        72 |        73 |     79236 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1792 |      1792 |      1792 |      1792 |      1792 |      1792 |      5888 |     38049 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -5888 |     79236 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79236 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        24 |     38049 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -24 |     79236 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79236 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        43 |        43 |        43 |        43 |        43 |        43 |        46 |     38049 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -6 |     79236 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |        13 |     79236 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        19 |        19 |        19 |        19 |        19 |        19 |        23 |     38049 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |    117285 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -6 |     79236 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        26 |     79236 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       541 |       541 |       542 |       542 |       550 |       569 |       732 |     38049 |
|                  jbird                   |       128 |       129 |       129 |       129 |       129 |       129 |       149 |    117285 |
|                    Δ                     |      -413 |      -412 |      -413 |      -413 |      -421 |      -440 |      -583 |     79236 |
|              Improvement %               |        76 |        76 |        76 |        76 |        77 |        77 |        80 |     79236 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        20 |        20 |        20 |        20 |        20 |        20 |        22 |     38049 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |        20 |        20 |        20 |        20 |        20 |        20 |        18 |     79236 |
|              Improvement %               |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |       -82 |     79236 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93375 |     95935 |     96959 |     99199 |    102847 |    123455 |    140458 |      9825 |
|                  jbird                   |      7625 |      7959 |      8127 |      8215 |      8463 |      8919 |     32292 |     87187 |
|                    Δ                     |    -85750 |    -87976 |    -88832 |    -90984 |    -94384 |   -114536 |   -108166 |     77362 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        93 |        77 |     77362 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     94916 |     97471 |     98559 |    100799 |    104639 |    120447 |    138958 |      9825 |
|                  jbird                   |      9249 |      9631 |      9791 |      9919 |     10215 |     10839 |     25708 |     87187 |
|                    Δ                     |    -85667 |    -87840 |    -88768 |    -90880 |    -94424 |   -109608 |   -113250 |     77362 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        81 |     77362 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        10 |        10 |        10 |        10 |         8 |         7 |      9825 |
|                  jbird                   |       131 |       126 |       123 |       122 |       118 |       112 |        31 |     87187 |
|                    Δ                     |       120 |       116 |       113 |       112 |       108 |       104 |        24 |     77362 |
|              Improvement %               |      1091 |      1160 |      1130 |      1120 |      1080 |      1300 |       343 |     77362 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |       184 |       349 |       501 |       605 |       660 |       660 |      9825 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     87187 |
|                    Δ                     |         0 |      -151 |      -316 |      -468 |      -572 |      -627 |      -627 |     77362 |
|              Improvement %               |         0 |        82 |        91 |        93 |        95 |        95 |        95 |     77362 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9825 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     77362 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77362 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9825 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     77362 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77362 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9825 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     77362 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     77362 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9825 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87187 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     77362 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     77362 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2544 |      2560 |      2568 |      2576 |      2585 |      2728 |      2770 |      9825 |
|                  jbird                   |       207 |       207 |       207 |       207 |       207 |       207 |       249 |     87187 |
|                    Δ                     |     -2337 |     -2353 |     -2361 |     -2369 |     -2378 |     -2521 |     -2521 |     77362 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     77362 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9825 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     77362 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     77362 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     18952 |     19202 |     19317 |     19431 |     19775 |     20578 |     20578 |        52 |
|                  jbird                   |      1830 |      1888 |      1965 |      1992 |      2011 |      2066 |      2230 |       513 |
|                    Δ                     |    -17122 |    -17314 |    -17352 |    -17439 |    -17764 |    -18512 |    -18348 |       461 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       461 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     18944 |     19202 |     19317 |     19415 |     19759 |     20571 |     20571 |        52 |
|                  jbird                   |      1832 |      1889 |      1967 |      1993 |      2013 |      2068 |      2233 |       513 |
|                    Δ                     |    -17112 |    -17313 |    -17350 |    -17422 |    -17746 |    -18503 |    -18338 |       461 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       461 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        53 |        52 |        52 |        51 |        51 |        49 |        49 |        52 |
|                  jbird                   |       546 |       530 |       509 |       502 |       497 |       484 |       448 |       513 |
|                    Δ                     |       493 |       478 |       457 |       451 |       446 |       435 |       399 |       461 |
|              Improvement %               |       930 |       919 |       879 |       884 |       875 |       888 |       814 |       461 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        42 |        63 |        85 |       107 |       121 |       129 |       129 |        52 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       513 |
|                    Δ                     |        -4 |       -25 |       -47 |       -69 |       -83 |       -91 |       -91 |       461 |
|              Improvement %               |        10 |        40 |        55 |        64 |        69 |        71 |        71 |       461 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1335360 |   1335520 |   1335520 |   1335520 |   1335520 |   1335520 |   1335520 |        52 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |  -1335360 |  -1335520 |  -1335520 |  -1335520 |  -1335520 |  -1335520 |  -1335520 |       461 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       461 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15130 |     15132 |     15132 |     15132 |     15132 |     15132 |     15132 |        52 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |    -15130 |    -15132 |    -15132 |    -15132 |    -15132 |    -15132 |    -15132 |       461 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       461 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        44 |        44 |        44 |        44 |        44 |        44 |        44 |        52 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       513 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       461 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       461 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10637 |     10637 |     10637 |     10637 |     10637 |     10637 |     10637 |        52 |
|                  jbird                   |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |       513 |
|                    Δ                     |     -6595 |     -6595 |     -6595 |     -6595 |     -6595 |     -6595 |     -6595 |       461 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       461 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       516 |       516 |       516 |       516 |       516 |       537 |       537 |        52 |
|                  jbird                   |        46 |        46 |        46 |        46 |        46 |        46 |        47 |       513 |
|                    Δ                     |      -470 |      -470 |      -470 |      -470 |      -470 |      -491 |      -490 |       461 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |       461 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        52 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       513 |
|                    Δ                     |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       461 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       461 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7870 |      8024 |      8090 |      8131 |      8208 |      8479 |      8731 |       124 |
|                  jbird                   |       624 |       640 |       647 |       654 |       666 |       703 |       772 |      1532 |
|                    Δ                     |     -7246 |     -7384 |     -7443 |     -7477 |     -7542 |     -7776 |     -7959 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1408 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7862 |      8024 |      8086 |      8122 |      8204 |      8479 |      8730 |       124 |
|                  jbird                   |       626 |       642 |       649 |       656 |       666 |       699 |       775 |      1532 |
|                    Δ                     |     -7236 |     -7382 |     -7437 |     -7466 |     -7538 |     -7780 |     -7955 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1408 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       127 |       125 |       124 |       123 |       122 |       118 |       115 |       124 |
|                  jbird                   |      1602 |      1564 |      1547 |      1530 |      1502 |      1423 |      1296 |      1532 |
|                    Δ                     |      1475 |      1439 |      1423 |      1407 |      1380 |      1305 |      1181 |      1408 |
|              Improvement %               |      1161 |      1151 |      1148 |      1144 |      1131 |      1106 |      1027 |      1408 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        61 |        86 |       113 |       129 |       138 |       138 |       124 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1532 |
|                    Δ                     |        -1 |       -26 |       -51 |       -78 |       -94 |      -103 |      -103 |      1408 |
|              Improvement %               |         3 |        43 |        59 |        69 |        73 |        75 |        75 |      1408 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       124 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       124 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       124 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1408 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1408 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       124 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1532 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1408 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1408 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       196 |       196 |       196 |       196 |       196 |       203 |       205 |       124 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |      1532 |
|                    Δ                     |      -179 |      -179 |      -179 |      -179 |      -179 |      -186 |      -188 |      1408 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        92 |      1408 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       124 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1408 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1408 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       691 |       724 |       744 |       762 |       778 |       805 |       884 |      1336 |
|                  jbird                   |       150 |       154 |       155 |       157 |       166 |       180 |       252 |      6236 |
|                    Δ                     |      -541 |      -570 |      -589 |      -605 |      -612 |      -625 |      -632 |      4900 |
|              Improvement %               |        78 |        79 |        79 |        79 |        79 |        78 |        71 |      4900 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       693 |       726 |       745 |       764 |       780 |       801 |       864 |      1336 |
|                  jbird                   |       151 |       155 |       157 |       159 |       168 |       178 |       254 |      6236 |
|                    Δ                     |      -542 |      -571 |      -588 |      -605 |      -612 |      -623 |      -610 |      4900 |
|              Improvement %               |        78 |        79 |        79 |        79 |        78 |        78 |        71 |      4900 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1447 |      1382 |      1344 |      1312 |      1285 |      1243 |      1131 |      1336 |
|                  jbird                   |      6680 |      6511 |      6455 |      6359 |      6035 |      5547 |      3972 |      6236 |
|                    Δ                     |      5233 |      5129 |      5111 |      5047 |      4750 |      4304 |      2841 |      4900 |
|              Improvement %               |       362 |       371 |       380 |       385 |       370 |       346 |       251 |      4900 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |       123 |       218 |       311 |       363 |       397 |       402 |      1336 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      6236 |
|                    Δ                     |         0 |       -90 |      -185 |      -278 |      -330 |      -364 |      -369 |      4900 |
|              Improvement %               |         0 |        73 |        85 |        89 |        91 |        92 |        92 |      4900 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |      1336 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      4900 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4900 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1443 |      1336 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1443 |      4900 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4900 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1451 |      1451 |      1451 |      1451 |      1451 |      1451 |      1454 |      1336 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |      -537 |      -537 |      -537 |      -537 |      -537 |      -537 |      -540 |      4900 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |      4900 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       315 |       315 |       315 |       315 |       315 |       315 |       319 |      1336 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      6236 |
|                    Δ                     |       -38 |       -38 |       -38 |       -38 |       -38 |       -38 |       -42 |      4900 |
|              Improvement %               |        12 |        12 |        12 |        12 |        12 |        12 |        13 |      4900 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     18301 |     18350 |     18350 |     18383 |     18416 |     18907 |     18957 |      1336 |
|                  jbird                   |      3682 |      3684 |      3684 |      3684 |      3684 |      3701 |      3706 |      6236 |
|                    Δ                     |    -14619 |    -14666 |    -14666 |    -14699 |    -14732 |    -15206 |    -15251 |      4900 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |      4900 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1336 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |       903 |       903 |       903 |       903 |       903 |       903 |       903 |      4900 |
|              Improvement %               |     -8209 |     -8209 |     -8209 |     -8209 |     -8209 |     -8209 |     -8209 |      4900 |

<p>
</details>

