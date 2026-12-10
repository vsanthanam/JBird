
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
|                swiftyjson                |      8583 |      8749 |      8856 |      9249 |      9396 |      9535 |      9613 |       112 |
|                  jbird                   |       889 |       920 |       936 |       954 |       984 |      1219 |      8205 |      1038 |
|                    Δ                     |     -7694 |     -7829 |     -7920 |     -8295 |     -8412 |     -8316 |     -1408 |       926 |
|              Improvement %               |        90 |        89 |        89 |        90 |        90 |        87 |        15 |       926 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8585 |      8741 |      8856 |      9249 |      9396 |      9535 |      9618 |       112 |
|                  jbird                   |       891 |       922 |       938 |       956 |       982 |      1196 |      1484 |      1038 |
|                    Δ                     |     -7694 |     -7819 |     -7918 |     -8293 |     -8414 |     -8339 |     -8134 |       926 |
|              Improvement %               |        90 |        89 |        89 |        90 |        90 |        87 |        85 |       926 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       117 |       114 |       113 |       108 |       106 |       105 |       104 |       112 |
|                  jbird                   |      1125 |      1088 |      1068 |      1048 |      1017 |       821 |       122 |      1038 |
|                    Δ                     |      1008 |       974 |       955 |       940 |       911 |       716 |        18 |       926 |
|              Improvement %               |       862 |       854 |       845 |       870 |       859 |       682 |        17 |       926 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        82 |       130 |       180 |       210 |       225 |       228 |       112 |
|                  jbird                   |        33 |        33 |        34 |        34 |        34 |        34 |        34 |      1038 |
|                    Δ                     |        -1 |       -49 |       -96 |      -146 |      -176 |      -191 |      -194 |       926 |
|              Improvement %               |         3 |        60 |        74 |        81 |        84 |        85 |        85 |       926 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       926 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       926 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       112 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1038 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       926 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       926 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       112 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1038 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       926 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       926 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       247 |       247 |       247 |       247 |       247 |       260 |       261 |       112 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1038 |
|                    Δ                     |      -221 |      -221 |      -221 |      -221 |      -221 |      -234 |      -235 |       926 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |       926 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       112 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1038 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       926 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       926 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8694 |      8847 |      8946 |      9454 |      9683 |     10273 |     10320 |       110 |
|                  jbird                   |       963 |       987 |       997 |      1017 |      1039 |      1106 |      1232 |       985 |
|                    Δ                     |     -7731 |     -7860 |     -7949 |     -8437 |     -8644 |     -9167 |     -9088 |       875 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       875 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8688 |      8839 |      8946 |      9445 |      9675 |     10273 |     10316 |       110 |
|                  jbird                   |       965 |       989 |       998 |      1017 |      1040 |      1109 |      1234 |       985 |
|                    Δ                     |     -7723 |     -7850 |     -7948 |     -8428 |     -8635 |     -9164 |     -9082 |       875 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       875 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       115 |       113 |       112 |       106 |       103 |        97 |        97 |       110 |
|                  jbird                   |      1038 |      1013 |      1003 |       984 |       963 |       905 |       811 |       985 |
|                    Δ                     |       923 |       900 |       891 |       878 |       860 |       808 |       714 |       875 |
|              Improvement %               |       803 |       796 |       796 |       828 |       835 |       833 |       736 |       875 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        82 |       128 |       177 |       207 |       224 |       224 |       110 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |        -1 |       -49 |       -95 |      -144 |      -174 |      -191 |      -191 |       875 |
|              Improvement %               |         3 |        60 |        74 |        81 |        84 |        85 |        85 |       875 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       875 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       875 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       875 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       875 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       110 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       875 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       875 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       110 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       875 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       875 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       248 |       248 |       248 |       249 |       249 |       262 |       262 |       110 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |      -221 |      -221 |      -221 |      -222 |      -222 |      -235 |      -234 |       875 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       875 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       110 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       875 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       875 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2145 |      2214 |      2288 |      2376 |      2400 |      2611 |      2624 |       435 |
|                  jbird                   |       225 |       233 |       235 |       238 |       245 |       265 |      6183 |      4132 |
|                    Δ                     |     -1920 |     -1981 |     -2053 |     -2138 |     -2155 |     -2346 |      3559 |      3697 |
|              Improvement %               |        90 |        89 |        90 |        90 |        90 |        90 |      -136 |      3697 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2146 |      2216 |      2292 |      2378 |      2398 |      2607 |      2619 |       435 |
|                  jbird                   |       226 |       235 |       237 |       240 |       247 |       264 |       343 |      4132 |
|                    Δ                     |     -1920 |     -1981 |     -2055 |     -2138 |     -2151 |     -2343 |     -2276 |      3697 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        90 |        87 |      3697 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       466 |       452 |       437 |       421 |       417 |       383 |       381 |       435 |
|                  jbird                   |      4453 |      4295 |      4259 |      4199 |      4081 |      3777 |       162 |      4132 |
|                    Δ                     |      3987 |      3843 |      3822 |      3778 |      3664 |      3394 |      -219 |      3697 |
|              Improvement %               |       856 |       850 |       875 |       897 |       879 |       886 |       -57 |      3697 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       128 |       176 |       202 |       222 |       222 |       435 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4132 |
|                    Δ                     |         0 |       -46 |       -96 |      -144 |      -170 |      -190 |      -190 |      3697 |
|              Improvement %               |         0 |        59 |        75 |        82 |        84 |        86 |        86 |      3697 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       435 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3697 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3697 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       435 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3697 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3697 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       435 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3697 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3697 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       435 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4132 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3697 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3697 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61860 |     61932 |     61932 |     61964 |     61997 |     65327 |     65327 |       435 |
|                  jbird                   |      6444 |      6447 |      6447 |      6451 |      6455 |      6504 |      6628 |      4132 |
|                    Δ                     |    -55416 |    -55485 |    -55485 |    -55513 |    -55542 |    -58823 |    -58699 |      3697 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3697 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       435 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3697 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3697 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2219 |      2292 |      2333 |      2378 |      2503 |      2900 |      2934 |       423 |
|                  jbird                   |       244 |       250 |       253 |       261 |       268 |       288 |       438 |      3847 |
|                    Δ                     |     -1975 |     -2042 |     -2080 |     -2117 |     -2235 |     -2612 |     -2496 |      3424 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        85 |      3424 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2221 |      2292 |      2331 |      2378 |      2499 |      2902 |      2940 |       423 |
|                  jbird                   |       246 |       252 |       255 |       263 |       270 |       287 |       445 |      3847 |
|                    Δ                     |     -1975 |     -2040 |     -2076 |     -2115 |     -2229 |     -2615 |     -2495 |      3424 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        85 |      3424 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       451 |       437 |       429 |       421 |       400 |       345 |       341 |       423 |
|                  jbird                   |      4091 |      3995 |      3957 |      3835 |      3739 |      3471 |      2284 |      3847 |
|                    Δ                     |      3640 |      3558 |      3528 |      3414 |      3339 |      3126 |      1943 |      3424 |
|              Improvement %               |       807 |       814 |       822 |       811 |       835 |       906 |       570 |      3424 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       125 |       170 |       199 |       214 |       217 |       423 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3847 |
|                    Δ                     |         0 |       -47 |       -94 |      -139 |      -168 |      -183 |      -186 |      3424 |
|              Improvement %               |         0 |        60 |        75 |        82 |        84 |        86 |        86 |      3424 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       423 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3424 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3424 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       423 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3424 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3424 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       423 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3424 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3424 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       423 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3847 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3424 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3424 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     63938 |     63996 |     64029 |     64029 |     64061 |     67413 |     67413 |       423 |
|                  jbird                   |      6757 |      6758 |      6758 |      6762 |      6775 |      6816 |      6932 |      3847 |
|                    Δ                     |    -57181 |    -57238 |    -57271 |    -57267 |    -57286 |    -60597 |    -60481 |      3424 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      3424 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       423 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3424 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3424 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4119 |      4227 |      4272 |      4346 |      4391 |      4805 |      5182 |       233 |
|                  jbird                   |       450 |       464 |       469 |       479 |       493 |       524 |       566 |      2095 |
|                    Δ                     |     -3669 |     -3763 |     -3803 |     -3867 |     -3898 |     -4281 |     -4616 |      1862 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1862 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4120 |      4227 |      4272 |      4346 |      4391 |      4801 |      5186 |       233 |
|                  jbird                   |       452 |       465 |       471 |       481 |       494 |       524 |       569 |      2095 |
|                    Δ                     |     -3668 |     -3762 |     -3801 |     -3865 |     -3897 |     -4277 |     -4617 |      1862 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1862 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       243 |       237 |       234 |       230 |       228 |       208 |       193 |       233 |
|                  jbird                   |      2221 |      2159 |      2133 |      2087 |      2029 |      1907 |      1766 |      2095 |
|                    Δ                     |      1978 |      1922 |      1899 |      1857 |      1801 |      1699 |      1573 |      1862 |
|              Improvement %               |       814 |       811 |       812 |       807 |       790 |       817 |       815 |      1862 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        83 |       135 |       183 |       215 |       235 |       235 |       233 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2095 |
|                    Δ                     |         0 |       -51 |      -103 |      -151 |      -183 |      -203 |      -203 |      1862 |
|              Improvement %               |         0 |        61 |        76 |        83 |        85 |        86 |        86 |      1862 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       233 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1862 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       233 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1862 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       233 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1862 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1862 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       233 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2095 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1862 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1862 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       122 |       122 |       122 |       122 |       122 |       129 |       129 |       233 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2095 |
|                    Δ                     |      -109 |      -109 |      -109 |      -109 |      -109 |      -116 |      -116 |      1862 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      1862 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       233 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1862 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1862 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4204 |      4403 |      4465 |      4522 |      4665 |      5181 |      5296 |       223 |
|                  jbird                   |       494 |       505 |       513 |       546 |       550 |       565 |       631 |      1899 |
|                    Δ                     |     -3710 |     -3898 |     -3952 |     -3976 |     -4115 |     -4616 |     -4665 |      1676 |
|              Improvement %               |        88 |        89 |        89 |        88 |        88 |        89 |        88 |      1676 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4206 |      4399 |      4465 |      4526 |      4661 |      5173 |      5298 |       223 |
|                  jbird                   |       496 |       506 |       515 |       548 |       553 |       563 |       634 |      1899 |
|                    Δ                     |     -3710 |     -3893 |     -3950 |     -3978 |     -4108 |     -4610 |     -4664 |      1676 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        89 |        88 |      1676 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       238 |       227 |       224 |       221 |       214 |       193 |       189 |       223 |
|                  jbird                   |      2023 |      1983 |      1951 |      1834 |      1817 |      1771 |      1584 |      1899 |
|                    Δ                     |      1785 |      1756 |      1727 |      1613 |      1603 |      1578 |      1395 |      1676 |
|              Improvement %               |       750 |       774 |       771 |       730 |       749 |       818 |       738 |      1676 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        81 |       130 |       177 |       207 |       224 |       227 |       223 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1899 |
|                    Δ                     |         0 |       -49 |       -98 |      -145 |      -175 |      -192 |      -195 |      1676 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |      1676 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1676 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1676 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1676 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1676 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       223 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1676 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1676 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       223 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1899 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1676 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1676 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       124 |       124 |       124 |       124 |       124 |       131 |       131 |       223 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1899 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -110 |      -117 |      -117 |      1676 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        89 |        89 |      1676 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       223 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1676 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1676 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43888 |     44138 |     44630 |     45023 |     45187 |     48679 |     48679 |        23 |
|                  jbird                   |      4517 |      4628 |      4817 |      4989 |      5050 |      5214 |      5359 |       208 |
|                    Δ                     |    -39371 |    -39510 |    -39813 |    -40034 |    -40137 |    -43465 |    -43320 |       185 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        89 |       185 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43857 |     44138 |     44597 |     44990 |     45187 |     48708 |     48708 |        23 |
|                  jbird                   |      4519 |      4633 |      4817 |      4985 |      5050 |      5222 |      5354 |       208 |
|                    Δ                     |    -39338 |    -39505 |    -39780 |    -40005 |    -40137 |    -43486 |    -43354 |       185 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        89 |       185 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        22 |        22 |        22 |        21 |        21 |        23 |
|                  jbird                   |       221 |       216 |       208 |       200 |       198 |       192 |       187 |       208 |
|                    Δ                     |       198 |       193 |       186 |       178 |       176 |       171 |       166 |       185 |
|              Improvement %               |       861 |       839 |       845 |       809 |       800 |       814 |       790 |       185 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       208 |
|                    Δ                     |       -13 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       185 |
|              Improvement %               |        23 |        55 |        71 |        78 |        81 |        82 |        82 |       185 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       185 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       185 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       208 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       185 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       185 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       208 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       185 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       185 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1235 |      1236 |      1236 |      1237 |      1237 |      1238 |      1238 |        23 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       208 |
|                    Δ                     |     -1107 |     -1108 |     -1108 |     -1109 |     -1109 |     -1109 |     -1108 |       185 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       185 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       208 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       185 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       185 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44885 |     45384 |     45613 |     45777 |     46072 |     46238 |     46238 |        22 |
|                  jbird                   |      4889 |      5042 |      5104 |      5149 |      5206 |      5439 |      5571 |       196 |
|                    Δ                     |    -39996 |    -40342 |    -40509 |    -40628 |    -40866 |    -40799 |    -40667 |       174 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       174 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44866 |     45351 |     45613 |     45744 |     46072 |     46212 |     46212 |        22 |
|                  jbird                   |      4891 |      5046 |      5104 |      5153 |      5202 |      5444 |      5575 |       196 |
|                    Δ                     |    -39975 |    -40305 |    -40509 |    -40591 |    -40870 |    -40768 |    -40637 |       174 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       174 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        22 |
|                  jbird                   |       205 |       198 |       196 |       194 |       192 |       184 |       179 |       196 |
|                    Δ                     |       183 |       176 |       174 |       172 |       170 |       162 |       157 |       174 |
|              Improvement %               |       832 |       800 |       791 |       782 |       773 |       736 |       714 |       174 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       145 |       196 |       222 |       240 |       240 |        22 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       196 |
|                    Δ                     |       -13 |       -56 |      -100 |      -151 |      -177 |      -195 |      -195 |       174 |
|              Improvement %               |        23 |        55 |        69 |        77 |        80 |        81 |        81 |       174 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       174 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       174 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       174 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       196 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       174 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       174 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       196 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       174 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       174 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1282 |      1282 |      1283 |      1283 |      1285 |      1285 |      1285 |        22 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       196 |
|                    Δ                     |     -1147 |     -1147 |     -1148 |     -1148 |     -1150 |     -1149 |     -1149 |       174 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       174 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       196 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       174 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       174 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       506 |       523 |       533 |       543 |       557 |       598 |       723 |      1852 |
|                  jbird                   |        59 |        61 |        61 |        62 |        64 |        79 |       159 |     15289 |
|                    Δ                     |      -447 |      -462 |      -472 |      -481 |      -493 |      -519 |      -564 |     13437 |
|              Improvement %               |        88 |        88 |        89 |        89 |        89 |        87 |        78 |     13437 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       508 |       525 |       535 |       545 |       557 |       600 |       725 |      1852 |
|                  jbird                   |        60 |        62 |        63 |        63 |        65 |        81 |       161 |     15289 |
|                    Δ                     |      -448 |      -463 |      -472 |      -482 |      -492 |      -519 |      -564 |     13437 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        86 |        78 |     13437 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1977 |      1912 |      1877 |      1842 |      1797 |      1674 |      1383 |      1852 |
|                  jbird                   |     17009 |     16495 |     16375 |     16231 |     15743 |     12591 |      6283 |     15289 |
|                    Δ                     |     15032 |     14583 |     14498 |     14389 |     13946 |     10917 |      4900 |     13437 |
|              Improvement %               |       760 |       763 |       772 |       781 |       776 |       652 |       354 |     13437 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        82 |       136 |       191 |       223 |       242 |       246 |      1852 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15289 |
|                    Δ                     |         0 |       -51 |      -105 |      -160 |      -192 |      -211 |      -215 |     13437 |
|              Improvement %               |         0 |        62 |        77 |        84 |        86 |        87 |        87 |     13437 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1852 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13437 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13437 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1852 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13437 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13437 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1852 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13437 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13437 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1852 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15289 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13437 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13437 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15272 |     15311 |     15319 |     15335 |     15352 |     16171 |     16193 |      1852 |
|                  jbird                   |      1633 |      1634 |      1635 |      1635 |      1635 |      1653 |      1685 |     15289 |
|                    Δ                     |    -13639 |    -13677 |    -13684 |    -13700 |    -13717 |    -14518 |    -14508 |     13437 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     13437 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1852 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13437 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13437 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       569 |       590 |       600 |       614 |       629 |       683 |       837 |      1644 |
|                  jbird                   |        63 |        65 |        66 |        67 |        70 |        85 |       145 |     14174 |
|                    Δ                     |      -506 |      -525 |      -534 |      -547 |      -559 |      -598 |      -692 |     12530 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        83 |     12530 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       571 |       592 |       602 |       616 |       630 |       683 |       841 |      1644 |
|                  jbird                   |        65 |        67 |        68 |        68 |        72 |        86 |       147 |     14174 |
|                    Δ                     |      -506 |      -525 |      -534 |      -548 |      -558 |      -597 |      -694 |     12530 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        83 |     12530 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1756 |      1694 |      1668 |      1628 |      1590 |      1464 |      1194 |      1644 |
|                  jbird                   |     15758 |     15279 |     15159 |     14983 |     14199 |     11719 |      6891 |     14174 |
|                    Δ                     |     14002 |     13585 |     13491 |     13355 |     12609 |     10255 |      5697 |     12530 |
|              Improvement %               |       797 |       802 |       809 |       820 |       793 |       700 |       477 |     12530 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        78 |       125 |       173 |       202 |       220 |       220 |      1644 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14174 |
|                    Δ                     |         0 |       -47 |       -94 |      -142 |      -171 |      -189 |      -189 |     12530 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |     12530 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1644 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12530 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12530 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1644 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12530 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12530 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1644 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12530 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12530 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1644 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14174 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12530 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12530 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16434 |     16474 |     16482 |     16499 |     16515 |     17334 |     17369 |      1644 |
|                  jbird                   |      1711 |      1711 |      1712 |      1713 |      1714 |      1733 |      1764 |     14174 |
|                    Δ                     |    -14723 |    -14763 |    -14770 |    -14786 |    -14801 |    -15601 |    -15605 |     12530 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     12530 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1644 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12530 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12530 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2372 |      2525 |      2585 |      2640 |      2691 |      3000 |      3077 |       386 |
|                  jbird                   |        62 |        66 |        67 |        69 |        73 |        82 |       126 |     13957 |
|                    Δ                     |     -2310 |     -2459 |     -2518 |     -2571 |     -2618 |     -2918 |     -2951 |     13571 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     13571 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2374 |      2527 |      2583 |      2638 |      2685 |      3004 |      3070 |       386 |
|                  jbird                   |        64 |        68 |        69 |        71 |        75 |        83 |       129 |     13957 |
|                    Δ                     |     -2310 |     -2459 |     -2514 |     -2567 |     -2610 |     -2921 |     -2941 |     13571 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     13571 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       422 |       396 |       387 |       379 |       372 |       333 |       325 |       386 |
|                  jbird                   |     16173 |     15079 |     14975 |     14455 |     13719 |     12183 |      7952 |     13957 |
|                    Δ                     |     15751 |     14683 |     14588 |     14076 |     13347 |     11850 |      7627 |     13571 |
|              Improvement %               |      3732 |      3708 |      3770 |      3714 |      3588 |      3559 |      2347 |     13571 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        39 |        47 |        55 |        60 |        63 |        63 |       386 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13957 |
|                    Δ                     |         0 |        -8 |       -16 |       -24 |       -29 |       -32 |       -32 |     13571 |
|              Improvement %               |         0 |        21 |        34 |        44 |        48 |        51 |        51 |     13571 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     13571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13571 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     13571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13571 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       386 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     13571 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     13571 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       386 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13957 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     13571 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     13571 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80568 |     80609 |     80609 |     80675 |     80675 |     85524 |     85732 |       386 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1956 |      1971 |      2204 |     13957 |
|                    Δ                     |    -78613 |    -78654 |    -78654 |    -78720 |    -78719 |    -83553 |    -83528 |     13571 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |     13571 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       386 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     13571 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13571 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56303 |     56787 |     57475 |     57803 |     58032 |     58649 |     58649 |        18 |
|                  jbird                   |      3314 |      3383 |      3420 |      3461 |      3516 |      3707 |      4019 |       291 |
|                    Δ                     |    -52989 |    -53404 |    -54055 |    -54342 |    -54516 |    -54942 |    -54630 |       273 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        93 |       273 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     56280 |     56754 |     57442 |     57770 |     57999 |     58626 |     58626 |        18 |
|                  jbird                   |      3319 |      3385 |      3422 |      3463 |      3514 |      3713 |      4012 |       291 |
|                    Δ                     |    -52961 |    -53369 |    -54020 |    -54307 |    -54485 |    -54913 |    -54614 |       273 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        93 |       273 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        18 |        18 |        17 |        17 |        17 |        17 |        17 |        18 |
|                  jbird                   |       302 |       296 |       293 |       289 |       284 |       270 |       249 |       291 |
|                    Δ                     |       284 |       278 |       276 |       272 |       267 |       253 |       232 |       273 |
|              Improvement %               |      1578 |      1544 |      1624 |      1600 |      1571 |      1488 |      1365 |       273 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        91 |       125 |       168 |       194 |       202 |       202 |        18 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |       -20 |       -53 |       -87 |      -130 |      -156 |      -164 |      -164 |       273 |
|              Improvement %               |        36 |        58 |        70 |        77 |        80 |        81 |        81 |       273 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       273 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       273 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       273 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       273 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       273 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       273 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        18 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       273 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       273 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1717 |      1718 |      1718 |      1718 |      1718 |      1718 |      1718 |        18 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |     -1601 |     -1602 |     -1602 |     -1601 |     -1601 |     -1601 |     -1601 |       273 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       273 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       273 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       273 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       136 |       138 |       141 |       148 |       190 |    236403 |      5243 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        29 |        59 |     40629 |
|                    Δ                     |       -92 |      -115 |      -117 |      -120 |      -127 |      -161 |   -236344 |     35386 |
|              Improvement %               |        82 |        85 |        85 |        85 |        86 |        85 |       100 |     35386 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       114 |       138 |       140 |       142 |       150 |       193 |       667 |      5243 |
|                  jbird                   |        22 |        22 |        23 |        23 |        23 |        31 |        53 |     40629 |
|                    Δ                     |       -92 |      -116 |      -117 |      -119 |      -127 |      -162 |      -614 |     35386 |
|              Improvement %               |        81 |        84 |        84 |        84 |        85 |        84 |        92 |     35386 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8922 |      7339 |      7235 |      7107 |      6779 |      5271 |         4 |      5243 |
|                  jbird                   |     49898 |     48607 |     48095 |     47551 |     46719 |     35039 |     17070 |     40629 |
|                    Δ                     |     40976 |     41268 |     40860 |     40444 |     39940 |     29768 |     17066 |     35386 |
|              Improvement %               |       459 |       562 |       565 |       569 |       589 |       565 |    426650 |     35386 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        40 |        50 |        59 |        65 |        69 |        69 |      5243 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40629 |
|                    Δ                     |         0 |        -9 |       -19 |       -28 |       -34 |       -38 |       -38 |     35386 |
|              Improvement %               |         0 |        22 |        38 |        47 |        52 |        55 |        55 |     35386 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      5243 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     35386 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     35386 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      5243 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     35386 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     35386 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      5243 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     35386 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     35386 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      5243 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40629 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     35386 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     35386 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3012 |      3013 |      3015 |      3021 |      3021 |      3172 |      3200 |      5243 |
|                  jbird                   |       556 |       556 |       556 |       557 |       557 |       567 |       613 |     40629 |
|                    Δ                     |     -2456 |     -2457 |     -2459 |     -2464 |     -2464 |     -2605 |     -2587 |     35386 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        81 |     35386 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      5243 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     35386 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     35386 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1401 |      1465 |      1491 |      1526 |      1584 |      2482 |      3200 |       652 |
|                  jbird                   |        53 |        55 |        55 |        56 |        57 |        69 |       132 |     16881 |
|                    Δ                     |     -1348 |     -1410 |     -1436 |     -1470 |     -1527 |     -2413 |     -3068 |     16229 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        97 |        96 |     16229 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1403 |      1467 |      1490 |      1526 |      1582 |      2484 |      3205 |       652 |
|                  jbird                   |        55 |        56 |        57 |        58 |        59 |        71 |       136 |     16881 |
|                    Δ                     |     -1348 |     -1411 |     -1433 |     -1468 |     -1523 |     -2413 |     -3069 |     16229 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        97 |        96 |     16229 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       714 |       682 |       671 |       655 |       632 |       403 |       313 |       652 |
|                  jbird                   |     18765 |     18319 |     18127 |     17791 |     17503 |     14471 |      7554 |     16881 |
|                    Δ                     |     18051 |     17637 |     17456 |     17136 |     16871 |     14068 |      7241 |     16229 |
|              Improvement %               |      2528 |      2586 |      2601 |      2616 |      2669 |      3491 |      2313 |     16229 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        45 |        59 |        73 |        83 |        88 |        88 |       652 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16881 |
|                    Δ                     |         0 |       -14 |       -28 |       -42 |       -52 |       -57 |       -57 |     16229 |
|              Improvement %               |         0 |        31 |        47 |        58 |        63 |        65 |        65 |     16229 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       652 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     16229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16229 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       652 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     16229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16229 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       652 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     16229 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     16229 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       652 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16881 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     16229 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16229 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     47244 |     47284 |     47284 |     47284 |     47317 |     47972 |     48250 |       652 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1910 |     16881 |
|                    Δ                     |    -45682 |    -45721 |    -45721 |    -45721 |    -45754 |    -46394 |    -46340 |     16229 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     16229 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       652 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     16229 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     16229 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1057 |      1080 |      1094 |      1108 |      1123 |      1196 |      1338 |       909 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        45 |       124 |     26960 |
|                    Δ                     |     -1025 |     -1047 |     -1061 |     -1074 |     -1088 |     -1151 |     -1214 |     26051 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        91 |     26051 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1058 |      1082 |      1095 |      1108 |      1122 |      1197 |      1340 |       909 |
|                  jbird                   |        34 |        34 |        35 |        36 |        37 |        47 |       125 |     26960 |
|                    Δ                     |     -1024 |     -1048 |     -1060 |     -1072 |     -1085 |     -1150 |     -1215 |     26051 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        91 |     26051 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       946 |       926 |       915 |       903 |       891 |       837 |       748 |       909 |
|                  jbird                   |     31291 |     30623 |     30191 |     29455 |     28415 |     22479 |      8086 |     26960 |
|                    Δ                     |     30345 |     29697 |     29276 |     28552 |     27524 |     21642 |      7338 |     26051 |
|              Improvement %               |      3208 |      3207 |      3200 |      3162 |      3089 |      2586 |       981 |     26051 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        60 |        88 |       116 |       134 |       144 |       146 |       909 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26960 |
|                    Δ                     |         0 |       -29 |       -57 |       -85 |      -103 |      -113 |      -115 |     26051 |
|              Improvement %               |         0 |        48 |        65 |        73 |        77 |        78 |        79 |     26051 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       909 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     26051 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26051 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       909 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     26051 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26051 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       909 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     26051 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     26051 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       909 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26960 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     26051 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     26051 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     30910 |     30933 |     30933 |     30949 |     30982 |     32670 |     32931 |       909 |
|                  jbird                   |       947 |       948 |       948 |       948 |       948 |       953 |      1022 |     26960 |
|                    Δ                     |    -29963 |    -29985 |    -29985 |    -30001 |    -30034 |    -31717 |    -31909 |     26051 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     26051 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       909 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     26051 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     26051 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     86250 |     88703 |     89471 |     90367 |     91967 |    108223 |    129917 |     10660 |
|                  jbird                   |      7375 |      7667 |      7751 |      7919 |      8083 |     10215 |     43833 |     89138 |
|                    Δ                     |    -78875 |    -81036 |    -81720 |    -82448 |    -83884 |    -98008 |    -86084 |     78478 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        66 |     78478 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88083 |     90495 |     91263 |     92223 |     93823 |    107519 |    123166 |     10660 |
|                  jbird                   |      8999 |      9335 |      9423 |      9591 |      9839 |     12631 |     45542 |     89138 |
|                    Δ                     |    -79084 |    -81160 |    -81840 |    -82632 |    -83984 |    -94888 |    -77624 |     78478 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        63 |     78478 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        12 |        11 |        11 |        11 |        11 |         9 |         8 |     10660 |
|                  jbird                   |       136 |       130 |       129 |       126 |       124 |        98 |        23 |     89138 |
|                    Δ                     |       124 |       119 |       118 |       115 |       113 |        89 |        15 |     78478 |
|              Improvement %               |      1033 |      1082 |      1073 |      1045 |      1027 |       989 |       188 |     78478 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       196 |       372 |       544 |       647 |       711 |       720 |     10660 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     89138 |
|                    Δ                     |         0 |      -165 |      -341 |      -513 |      -616 |      -680 |      -689 |     78478 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |     78478 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     10660 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     78478 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78478 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |     10660 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     78478 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78478 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |     10660 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     78478 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     78478 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |     10660 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89138 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     78478 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     78478 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2481 |      2499 |      2507 |      2515 |      2523 |      2658 |      2703 |     10660 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     89138 |
|                    Δ                     |     -2276 |     -2294 |     -2302 |     -2310 |     -2318 |     -2448 |     -2458 |     78478 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     78478 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     10660 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     78478 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     78478 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7748 |      7934 |      8004 |      8065 |      8126 |      8544 |      8896 |       125 |
|                  jbird                   |       624 |       637 |       644 |       654 |       670 |       708 |       843 |      1533 |
|                    Δ                     |     -7124 |     -7297 |     -7360 |     -7411 |     -7456 |     -7836 |     -8053 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1408 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7749 |      7926 |      7999 |      8065 |      8126 |      8544 |      8899 |       125 |
|                  jbird                   |       626 |       639 |       645 |       656 |       670 |       709 |       846 |      1533 |
|                    Δ                     |     -7123 |     -7287 |     -7354 |     -7409 |     -7456 |     -7835 |     -8053 |      1408 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        90 |      1408 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       129 |       126 |       125 |       124 |       123 |       117 |       112 |       125 |
|                  jbird                   |      1602 |      1569 |      1555 |      1530 |      1493 |      1414 |      1187 |      1533 |
|                    Δ                     |      1473 |      1443 |      1430 |      1406 |      1370 |      1297 |      1075 |      1408 |
|              Improvement %               |      1142 |      1145 |      1144 |      1134 |      1114 |      1109 |       960 |      1408 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        59 |        86 |       111 |       127 |       136 |       136 |       125 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |        -1 |       -27 |       -54 |       -78 |       -94 |      -103 |      -103 |      1408 |
|              Improvement %               |         3 |        46 |        63 |        70 |        74 |        76 |        76 |      1408 |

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
|                swiftyjson                |       201 |       201 |       201 |       202 |       202 |       211 |       211 |       125 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |      -185 |      -185 |      -185 |      -186 |      -186 |      -194 |      -194 |      1408 |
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

