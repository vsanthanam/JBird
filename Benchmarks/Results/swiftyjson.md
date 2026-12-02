
## Comparing results between 'swiftyjson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.2.0: Wed Oct 28 21:51:24 PDT 2026; root:xnu-13432.41.4~62/RELEASE_ARM64_T6050
```
## JBirdBenchmark

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8449 |      8798 |      8872 |      8978 |      9175 |     11059 |     12077 |       112 |
|                  jbird                   |       899 |       947 |       974 |       993 |      1008 |      1273 |      6976 |      1006 |
|                    Δ                     |     -7550 |     -7851 |     -7898 |     -7985 |     -8167 |     -9786 |     -5101 |       894 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        42 |       894 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8451 |      8798 |      8872 |      8970 |      9175 |     11059 |     12082 |       112 |
|                  jbird                   |       901 |       949 |       975 |       994 |      1009 |      1234 |      1431 |      1006 |
|                    Δ                     |     -7550 |     -7849 |     -7897 |     -7976 |     -8166 |     -9825 |    -10651 |       894 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       894 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       118 |       114 |       113 |       111 |       109 |        90 |        83 |       112 |
|                  jbird                   |      1112 |      1056 |      1027 |      1008 |       992 |       786 |       143 |      1006 |
|                    Δ                     |       994 |       942 |       914 |       897 |       883 |       696 |        60 |       894 |
|              Improvement %               |       842 |       826 |       809 |       808 |       810 |       773 |        72 |       894 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        82 |       132 |       180 |       209 |       227 |       229 |       112 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1006 |
|                    Δ                     |        -1 |       -49 |       -99 |      -147 |      -176 |      -194 |      -196 |       894 |
|              Improvement %               |         3 |        60 |        75 |        82 |        84 |        85 |        86 |       894 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       894 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       894 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       112 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       894 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       894 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       112 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1006 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       894 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       894 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       112 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1006 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       894 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       894 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       247 |       247 |       247 |       248 |       248 |       252 |       253 |       112 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1006 |
|                    Δ                     |      -221 |      -221 |      -221 |      -222 |      -222 |      -226 |      -227 |       894 |
|              Improvement %               |        89 |        89 |        89 |        90 |        90 |        90 |        90 |       894 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       112 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1006 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       894 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       894 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8625 |      8749 |      8815 |      8888 |      9208 |      9814 |      9846 |       113 |
|                  jbird                   |       990 |      1029 |      1055 |      1070 |      1086 |      1138 |      1236 |       947 |
|                    Δ                     |     -7635 |     -7720 |     -7760 |     -7818 |     -8122 |     -8676 |     -8610 |       834 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        87 |       834 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8623 |      8749 |      8815 |      8888 |      9216 |      9806 |      9841 |       113 |
|                  jbird                   |       992 |      1031 |      1057 |      1071 |      1087 |      1138 |      1242 |       947 |
|                    Δ                     |     -7631 |     -7718 |     -7758 |     -7817 |     -8129 |     -8668 |     -8599 |       834 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |       834 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       116 |       114 |       113 |       113 |       109 |       102 |       102 |       113 |
|                  jbird                   |      1010 |       972 |       948 |       935 |       921 |       879 |       809 |       947 |
|                    Δ                     |       894 |       858 |       835 |       822 |       812 |       777 |       707 |       834 |
|              Improvement %               |       771 |       753 |       739 |       727 |       745 |       762 |       693 |       834 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        85 |       132 |       182 |       212 |       229 |       231 |       113 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       947 |
|                    Δ                     |        -1 |       -52 |       -99 |      -149 |      -179 |      -196 |      -198 |       834 |
|              Improvement %               |         3 |        61 |        75 |        82 |        84 |        86 |        86 |       834 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       113 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       834 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       834 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       113 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       834 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       834 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       113 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       947 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       834 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       834 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       113 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       947 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       834 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       834 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       248 |       248 |       248 |       248 |       248 |       253 |       254 |       113 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       947 |
|                    Δ                     |      -221 |      -221 |      -221 |      -221 |      -221 |      -226 |      -226 |       834 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       834 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       113 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       947 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       834 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       834 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2206 |      2310 |      2355 |      2388 |      2419 |      2570 |      2646 |       425 |
|                  jbird                   |       232 |       242 |       250 |       255 |       267 |       278 |       296 |      3937 |
|                    Δ                     |     -1974 |     -2068 |     -2105 |     -2133 |     -2152 |     -2292 |     -2350 |      3512 |
|              Improvement %               |        89 |        90 |        89 |        89 |        89 |        89 |        89 |      3512 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2213 |      2310 |      2355 |      2390 |      2423 |      2570 |      2648 |       425 |
|                  jbird                   |       234 |       244 |       252 |       257 |       266 |       279 |       299 |      3937 |
|                    Δ                     |     -1979 |     -2066 |     -2103 |     -2133 |     -2157 |     -2291 |     -2349 |      3512 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      3512 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       453 |       433 |       425 |       419 |       414 |       389 |       378 |       425 |
|                  jbird                   |      4309 |      4135 |      4001 |      3921 |      3753 |      3597 |      3380 |      3937 |
|                    Δ                     |      3856 |      3702 |      3576 |      3502 |      3339 |      3208 |      3002 |      3512 |
|              Improvement %               |       851 |       855 |       841 |       836 |       807 |       825 |       794 |      3512 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       124 |       172 |       200 |       216 |       219 |       425 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3937 |
|                    Δ                     |         0 |       -47 |       -93 |      -141 |      -169 |      -185 |      -188 |      3512 |
|              Improvement %               |         0 |        60 |        75 |        82 |        84 |        86 |        86 |      3512 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       425 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3512 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3512 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       425 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3512 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3512 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       425 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3512 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3512 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       425 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3937 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3512 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3512 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     63433 |     63504 |     63504 |     63537 |     63570 |     66879 |     66968 |       425 |
|                  jbird                   |      6453 |      6455 |      6455 |      6459 |      6459 |      6513 |      6632 |      3937 |
|                    Δ                     |    -56980 |    -57049 |    -57049 |    -57078 |    -57111 |    -60366 |    -60336 |      3512 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3512 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       425 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3512 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3512 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2049 |      2195 |      2241 |      2275 |      2353 |      2726 |      2833 |       443 |
|                  jbird                   |       252 |       265 |       271 |       276 |       283 |       299 |       323 |      3636 |
|                    Δ                     |     -1797 |     -1930 |     -1970 |     -1999 |     -2070 |     -2427 |     -2510 |      3193 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        89 |        89 |      3193 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2051 |      2195 |      2241 |      2275 |      2349 |      2726 |      2835 |       443 |
|                  jbird                   |       253 |       267 |       273 |       279 |       285 |       296 |       326 |      3636 |
|                    Δ                     |     -1798 |     -1928 |     -1968 |     -1996 |     -2064 |     -2430 |     -2509 |      3193 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        89 |        89 |      3193 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       488 |       456 |       447 |       440 |       425 |       367 |       353 |       443 |
|                  jbird                   |      3976 |      3777 |      3689 |      3619 |      3531 |      3345 |      3098 |      3636 |
|                    Δ                     |      3488 |      3321 |      3242 |      3179 |      3106 |      2978 |      2745 |      3193 |
|              Improvement %               |       715 |       728 |       725 |       722 |       731 |       811 |       778 |      3193 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        79 |       129 |       177 |       208 |       225 |       227 |       443 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3636 |
|                    Δ                     |         0 |       -48 |       -98 |      -146 |      -177 |      -194 |      -196 |      3193 |
|              Improvement %               |         0 |        61 |        76 |        82 |        85 |        86 |        86 |      3193 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       443 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3193 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3193 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       443 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3193 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3193 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       443 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3193 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3193 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       443 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3636 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3193 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3193 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61676 |     61735 |     61768 |     61800 |     61833 |     65143 |     65195 |       443 |
|                  jbird                   |      6766 |      6771 |      6771 |      6775 |      6783 |      6824 |      6945 |      3636 |
|                    Δ                     |    -54910 |    -54964 |    -54997 |    -55025 |    -55050 |    -58319 |    -58250 |      3193 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      3193 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       443 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3193 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3193 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4302 |      4502 |      4592 |      4657 |      4747 |      5034 |      5342 |       218 |
|                  jbird                   |       455 |       478 |       491 |       501 |       509 |       529 |       565 |      2023 |
|                    Δ                     |     -3847 |     -4024 |     -4101 |     -4156 |     -4238 |     -4505 |     -4777 |      1805 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1805 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4295 |      4502 |      4588 |      4657 |      4747 |      5030 |      5344 |       218 |
|                  jbird                   |       457 |       480 |       493 |       503 |       510 |       527 |       564 |      2023 |
|                    Δ                     |     -3838 |     -4022 |     -4095 |     -4154 |     -4237 |     -4503 |     -4780 |      1805 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      1805 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       232 |       222 |       218 |       215 |       211 |       199 |       187 |       218 |
|                  jbird                   |      2197 |      2093 |      2036 |      1997 |      1965 |      1892 |      1769 |      2023 |
|                    Δ                     |      1965 |      1871 |      1818 |      1782 |      1754 |      1693 |      1582 |      1805 |
|              Improvement %               |       847 |       843 |       834 |       829 |       831 |       851 |       846 |      1805 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        78 |       127 |       174 |       205 |       219 |       221 |       218 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2023 |
|                    Δ                     |         0 |       -46 |       -95 |      -142 |      -173 |      -187 |      -189 |      1805 |
|              Improvement %               |         0 |        59 |        75 |        82 |        84 |        85 |        86 |      1805 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1805 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1805 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1805 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1805 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       218 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1805 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1805 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       218 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2023 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1805 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1805 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       126 |       126 |       126 |       126 |       133 |       133 |       218 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2023 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -120 |      -120 |      1805 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1805 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       218 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1805 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1805 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4458 |      4612 |      4686 |      4743 |      4813 |      5128 |      5650 |       213 |
|                  jbird                   |       497 |       520 |       536 |       542 |       551 |       568 |      1050 |      1862 |
|                    Δ                     |     -3961 |     -4092 |     -4150 |     -4201 |     -4262 |     -4560 |     -4600 |      1649 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        81 |      1649 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4460 |      4616 |      4682 |      4743 |      4813 |      5124 |      5654 |       213 |
|                  jbird                   |       499 |       522 |       538 |       544 |       552 |       569 |      1033 |      1862 |
|                    Δ                     |     -3961 |     -4094 |     -4144 |     -4199 |     -4261 |     -4555 |     -4621 |      1649 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        82 |      1649 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       224 |       217 |       214 |       211 |       208 |       195 |       177 |       213 |
|                  jbird                   |      2013 |      1922 |      1868 |      1846 |      1816 |      1762 |       953 |      1862 |
|                    Δ                     |      1789 |      1705 |      1654 |      1635 |      1608 |      1567 |       776 |      1649 |
|              Improvement %               |       799 |       786 |       773 |       775 |       773 |       804 |       438 |      1649 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        79 |       125 |       172 |       200 |       216 |       218 |       213 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1862 |
|                    Δ                     |         0 |       -47 |       -93 |      -140 |      -168 |      -184 |      -186 |      1649 |
|              Improvement %               |         0 |        59 |        74 |        81 |        84 |        85 |        85 |      1649 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       213 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1649 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1649 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       213 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1649 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1649 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       213 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1649 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1649 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       213 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1862 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1649 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1649 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       127 |       127 |       127 |       127 |       127 |       134 |       134 |       213 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1862 |
|                    Δ                     |      -114 |      -113 |      -113 |      -113 |      -113 |      -120 |      -120 |      1649 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        90 |        90 |      1649 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       213 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1649 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1649 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44002 |     44401 |     44630 |     45318 |     46367 |     48102 |     48102 |        23 |
|                  jbird                   |      4663 |      4911 |      5136 |      5657 |      5886 |      6454 |      6454 |       189 |
|                    Δ                     |    -39339 |    -39490 |    -39494 |    -39661 |    -40481 |    -41648 |    -41648 |       166 |
|              Improvement %               |        89 |        89 |        88 |        88 |        87 |        87 |        87 |       166 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43982 |     44401 |     44597 |     45318 |     46367 |     48086 |     48086 |        23 |
|                  jbird                   |      4664 |      4915 |      5136 |      5657 |      5878 |      6451 |      6460 |       189 |
|                    Δ                     |    -39318 |    -39486 |    -39461 |    -39661 |    -40489 |    -41635 |    -41626 |       166 |
|              Improvement %               |        89 |        89 |        88 |        88 |        87 |        87 |        87 |       166 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        22 |        22 |        22 |        21 |        21 |        23 |
|                  jbird                   |       214 |       204 |       195 |       177 |       170 |       155 |       155 |       189 |
|                    Δ                     |       191 |       181 |       173 |       155 |       148 |       134 |       134 |       166 |
|              Improvement %               |       830 |       787 |       786 |       705 |       673 |       638 |       638 |       166 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       189 |
|                    Δ                     |       -14 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       166 |
|              Improvement %               |        25 |        55 |        71 |        78 |        81 |        82 |        82 |       166 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       166 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       166 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       166 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       166 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       189 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       166 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       166 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       189 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       166 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       166 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1247 |      1248 |      1248 |      1249 |      1249 |      1250 |      1250 |        23 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       129 |       130 |       189 |
|                    Δ                     |     -1118 |     -1119 |     -1119 |     -1120 |     -1120 |     -1121 |     -1120 |       166 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       166 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       189 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       166 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       166 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43703 |     44007 |     44270 |     44532 |     44794 |     45086 |     45086 |        23 |
|                  jbird                   |      5040 |      5263 |      5378 |      5485 |      5562 |      7205 |      8286 |       185 |
|                    Δ                     |    -38663 |    -38744 |    -38892 |    -39047 |    -39232 |    -37881 |    -36800 |       162 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        84 |        82 |       162 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43685 |     43975 |     44237 |     44532 |     44794 |     45065 |     45065 |        23 |
|                  jbird                   |      5041 |      5263 |      5378 |      5485 |      5554 |      6230 |      6629 |       185 |
|                    Δ                     |    -38644 |    -38712 |    -38859 |    -39047 |    -39240 |    -38835 |    -38436 |       162 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        86 |        85 |       162 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       198 |       190 |       186 |       182 |       180 |       139 |       121 |       185 |
|                    Δ                     |       175 |       167 |       163 |       160 |       158 |       117 |        99 |       162 |
|              Improvement %               |       761 |       726 |       709 |       727 |       718 |       532 |       450 |       162 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        43 |        45 |        45 |        46 |        46 |        46 |        46 |       185 |
|                    Δ                     |       -14 |       -56 |      -108 |      -159 |      -185 |      -202 |      -202 |       162 |
|              Improvement %               |        25 |        55 |        71 |        78 |        80 |        81 |        81 |       162 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       185 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       162 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       162 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       185 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       162 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       162 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1239 |      1239 |      1239 |      1240 |      1240 |      1241 |      1241 |        23 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       185 |
|                    Δ                     |     -1104 |     -1104 |     -1104 |     -1105 |     -1105 |     -1105 |     -1105 |       162 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       162 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       185 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       162 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       162 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       548 |       576 |       592 |       605 |       614 |       639 |       735 |      1680 |
|                  jbird                   |        59 |        64 |        65 |        65 |        67 |        70 |       117 |     14555 |
|                    Δ                     |      -489 |      -512 |      -527 |      -540 |      -547 |      -569 |      -618 |     12875 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        84 |     12875 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       550 |       578 |       594 |       606 |       614 |       642 |       738 |      1680 |
|                  jbird                   |        61 |        66 |        66 |        67 |        69 |        73 |        97 |     14555 |
|                    Δ                     |      -489 |      -512 |      -528 |      -539 |      -545 |      -569 |      -641 |     12875 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        87 |     12875 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1824 |      1737 |      1688 |      1655 |      1628 |      1564 |      1361 |      1680 |
|                  jbird                   |     16902 |     15663 |     15487 |     15287 |     14967 |     14343 |      8523 |     14555 |
|                    Δ                     |     15078 |     13926 |     13799 |     13632 |     13339 |     12779 |      7162 |     12875 |
|              Improvement %               |       827 |       802 |       817 |       824 |       819 |       817 |       526 |     12875 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        79 |       127 |       178 |       205 |       225 |       225 |      1680 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14555 |
|                    Δ                     |         0 |       -48 |       -96 |      -147 |      -174 |      -194 |      -194 |     12875 |
|              Improvement %               |         0 |        61 |        76 |        83 |        85 |        86 |        86 |     12875 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1680 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12875 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12875 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1680 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12875 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12875 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1680 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12875 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12875 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1680 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14555 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12875 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12875 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15953 |     15991 |     15999 |     16015 |     16032 |     16859 |     16890 |      1680 |
|                  jbird                   |      1636 |      1637 |      1637 |      1638 |      1638 |      1656 |      1684 |     14555 |
|                    Δ                     |    -14317 |    -14354 |    -14362 |    -14377 |    -14394 |    -15203 |    -15206 |     12875 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     12875 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1680 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12875 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12875 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       557 |       589 |       603 |       620 |       631 |       681 |       722 |      1643 |
|                  jbird                   |        65 |        70 |        70 |        71 |        72 |        74 |       113 |     13502 |
|                    Δ                     |      -492 |      -519 |      -533 |      -549 |      -559 |      -607 |      -609 |     11859 |
|              Improvement %               |        88 |        88 |        88 |        89 |        89 |        89 |        84 |     11859 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       559 |       592 |       605 |       621 |       632 |       682 |       723 |      1643 |
|                  jbird                   |        66 |        71 |        72 |        73 |        73 |        77 |       101 |     13502 |
|                    Δ                     |      -493 |      -521 |      -533 |      -548 |      -559 |      -605 |      -622 |     11859 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        89 |        86 |     11859 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1795 |      1697 |      1660 |      1614 |      1585 |      1468 |      1386 |      1643 |
|                  jbird                   |     15494 |     14359 |     14255 |     14127 |     13991 |     13535 |      8882 |     13502 |
|                    Δ                     |     13699 |     12662 |     12595 |     12513 |     12406 |     12067 |      7496 |     11859 |
|              Improvement %               |       763 |       746 |       759 |       775 |       783 |       822 |       541 |     11859 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        78 |       126 |       173 |       201 |       220 |       220 |      1643 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13502 |
|                    Δ                     |         0 |       -47 |       -95 |      -142 |      -170 |      -189 |      -189 |     11859 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |     11859 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1643 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     11859 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11859 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1643 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     11859 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11859 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1643 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     11859 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     11859 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1643 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13502 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     11859 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     11859 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15992 |     16032 |     16040 |     16056 |     16073 |     16908 |     16925 |      1643 |
|                  jbird                   |      1713 |      1715 |      1715 |      1716 |      1716 |      1734 |      1762 |     13502 |
|                    Δ                     |    -14279 |    -14317 |    -14325 |    -14340 |    -14357 |    -15174 |    -15163 |     11859 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     11859 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1643 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     11859 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     11859 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2286 |      2427 |      2486 |      2564 |      2621 |      2712 |      2869 |       400 |
|                  jbird                   |        64 |        73 |        76 |        78 |        81 |        89 |       184 |     12568 |
|                    Δ                     |     -2222 |     -2354 |     -2410 |     -2486 |     -2540 |     -2623 |     -2685 |     12168 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        94 |     12168 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2287 |      2427 |      2490 |      2566 |      2623 |      2714 |      2872 |       400 |
|                  jbird                   |        66 |        75 |        78 |        80 |        83 |        90 |       154 |     12568 |
|                    Δ                     |     -2221 |     -2352 |     -2412 |     -2486 |     -2540 |     -2624 |     -2718 |     12168 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        95 |     12168 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       438 |       412 |       402 |       390 |       381 |       355 |       348 |       400 |
|                  jbird                   |     15656 |     13703 |     13191 |     12759 |     12375 |     11295 |      5438 |     12568 |
|                    Δ                     |     15218 |     13291 |     12789 |     12369 |     11994 |     10940 |      5090 |     12168 |
|              Improvement %               |      3474 |      3226 |      3181 |      3172 |      3148 |      3082 |      1463 |     12168 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        39 |        48 |        56 |        61 |        64 |        64 |       400 |
|                  jbird                   |        30 |        31 |        32 |        32 |        32 |        32 |        32 |     12568 |
|                    Δ                     |         0 |        -8 |       -16 |       -24 |       -29 |       -32 |       -32 |     12168 |
|              Improvement %               |         0 |        21 |        33 |        43 |        48 |        50 |        50 |     12168 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       400 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     12168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12168 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       400 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     12168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12168 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       400 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     12168 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     12168 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       400 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12568 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     12168 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     12168 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     76967 |     77005 |     77005 |     77070 |     77070 |     81920 |     82125 |       400 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2206 |     12568 |
|                    Δ                     |    -75013 |    -75050 |    -75050 |    -75115 |    -75115 |    -79950 |    -79919 |     12168 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        98 |        97 |     12168 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       400 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     12168 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12168 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     67806 |     68616 |     69534 |     71238 |     72483 |     73042 |     73042 |        15 |
|                  jbird                   |      3449 |      3598 |      3645 |      3701 |      3744 |      3822 |      4047 |       274 |
|                    Δ                     |    -64357 |    -65018 |    -65889 |    -67537 |    -68739 |    -69220 |    -68995 |       259 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        94 |       259 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     67775 |     68616 |     69534 |     71172 |     72483 |     73016 |     73016 |        15 |
|                  jbird                   |      3443 |      3596 |      3650 |      3701 |      3744 |      3824 |      4052 |       274 |
|                    Δ                     |    -64332 |    -65020 |    -65884 |    -67471 |    -68739 |    -69192 |    -68964 |       259 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        94 |       259 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        14 |        14 |        14 |        14 |        14 |        15 |
|                  jbird                   |       290 |       278 |       274 |       270 |       267 |       262 |       247 |       274 |
|                    Δ                     |       275 |       263 |       260 |       256 |       253 |       248 |       233 |       259 |
|              Improvement %               |      1833 |      1753 |      1857 |      1829 |      1807 |      1771 |      1664 |       259 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        82 |       117 |       151 |       168 |       177 |       177 |        15 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       274 |
|                    Δ                     |       -20 |       -44 |       -79 |      -113 |      -130 |      -139 |      -139 |       259 |
|              Improvement %               |        36 |        54 |        68 |        75 |        77 |        79 |        79 |       259 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        15 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       259 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       259 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        15 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       259 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       259 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        15 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       259 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       259 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        15 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       274 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       259 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       259 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1859 |      1859 |      1859 |      1859 |      1859 |      1860 |      1860 |        15 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       117 |       274 |
|                    Δ                     |     -1742 |     -1742 |     -1742 |     -1742 |     -1742 |     -1743 |     -1743 |       259 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       259 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        15 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       259 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       259 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       132 |       137 |       138 |       142 |       145 |       164 |       184 |      6971 |
|                  jbird                   |        20 |        22 |        23 |        23 |        23 |        24 |        44 |     37924 |
|                    Δ                     |      -112 |      -115 |      -115 |      -119 |      -122 |      -140 |      -140 |     30953 |
|              Improvement %               |        85 |        84 |        83 |        84 |        84 |        85 |        76 |     30953 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       134 |       138 |       140 |       143 |       147 |       158 |       184 |      6971 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        27 |        40 |     37924 |
|                    Δ                     |      -112 |      -114 |      -116 |      -118 |      -122 |      -131 |      -144 |     30953 |
|              Improvement %               |        84 |        83 |        83 |        83 |        83 |        83 |        78 |     30953 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7550 |      7315 |      7231 |      7067 |      6887 |      6119 |      5436 |      6971 |
|                  jbird                   |     48979 |     44799 |     44383 |     43967 |     43583 |     41247 |     22813 |     37924 |
|                    Δ                     |     41429 |     37484 |     37152 |     36900 |     36696 |     35128 |     17377 |     30953 |
|              Improvement %               |       549 |       512 |       514 |       522 |       533 |       574 |       320 |     30953 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        43 |        56 |        69 |        77 |        81 |        82 |      6971 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     37924 |
|                    Δ                     |         0 |       -12 |       -25 |       -38 |       -46 |       -50 |       -51 |     30953 |
|              Improvement %               |         0 |        28 |        45 |        55 |        60 |        62 |        62 |     30953 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6971 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     30953 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30953 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6971 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     30953 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30953 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6971 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     30953 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     30953 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6971 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     37924 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     30953 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     30953 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3030 |      3031 |      3033 |      3039 |      3041 |      3158 |      3203 |      6971 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       594 |     37924 |
|                    Δ                     |     -2473 |     -2474 |     -2476 |     -2481 |     -2483 |     -2590 |     -2609 |     30953 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        81 |     30953 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6971 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     30953 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     30953 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1421 |      1499 |      1531 |      1562 |      1610 |      1800 |      1879 |       647 |
|                  jbird                   |        52 |        59 |        61 |        62 |        63 |        67 |        91 |     15554 |
|                    Δ                     |     -1369 |     -1440 |     -1470 |     -1500 |     -1547 |     -1733 |     -1788 |     14907 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |     14907 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1423 |      1499 |      1532 |      1564 |      1611 |      1802 |      1881 |       647 |
|                  jbird                   |        54 |        61 |        63 |        64 |        65 |        69 |        94 |     15554 |
|                    Δ                     |     -1369 |     -1438 |     -1469 |     -1500 |     -1546 |     -1733 |     -1787 |     14907 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |     14907 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       704 |       667 |       654 |       640 |       621 |       556 |       532 |       647 |
|                  jbird                   |     19292 |     16927 |     16399 |     16199 |     15895 |     14855 |     11039 |     15554 |
|                    Δ                     |     18588 |     16260 |     15745 |     15559 |     15274 |     14299 |     10507 |     14907 |
|              Improvement %               |      2640 |      2438 |      2407 |      2431 |      2460 |      2572 |      1975 |     14907 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        45 |        59 |        73 |        82 |        87 |        88 |       647 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15554 |
|                    Δ                     |         0 |       -14 |       -28 |       -42 |       -51 |       -56 |       -57 |     14907 |
|              Improvement %               |         0 |        31 |        47 |        58 |        62 |        64 |        65 |     14907 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       647 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     14907 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14907 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       647 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     14907 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14907 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       647 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     14907 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     14907 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       647 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     15554 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     14907 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     14907 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     47082 |     47120 |     47120 |     47153 |     47153 |     50070 |     50229 |       647 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1781 |     15554 |
|                    Δ                     |    -45520 |    -45557 |    -45557 |    -45590 |    -45590 |    -48492 |    -48448 |     14907 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     14907 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       647 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     14907 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     14907 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1001 |      1056 |      1079 |      1103 |      1118 |      1181 |      1263 |       923 |
|                  jbird                   |        33 |        36 |        37 |        38 |        39 |        44 |        77 |     24356 |
|                    Δ                     |      -968 |     -1020 |     -1042 |     -1065 |     -1079 |     -1137 |     -1186 |     23433 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        94 |     23433 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1003 |      1058 |      1081 |      1104 |      1119 |      1182 |      1267 |       923 |
|                  jbird                   |        35 |        38 |        39 |        40 |        41 |        46 |        78 |     24356 |
|                    Δ                     |      -968 |     -1020 |     -1042 |     -1064 |     -1078 |     -1136 |     -1189 |     23433 |
|              Improvement %               |        97 |        96 |        96 |        96 |        96 |        96 |        94 |     23433 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       999 |       948 |       927 |       908 |       895 |       847 |       792 |       923 |
|                  jbird                   |     30457 |     27535 |     27071 |     26495 |     25615 |     22783 |     13036 |     24356 |
|                    Δ                     |     29458 |     26587 |     26144 |     25587 |     24720 |     21936 |     12244 |     23433 |
|              Improvement %               |      2949 |      2805 |      2820 |      2818 |      2762 |      2590 |      1546 |     23433 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        60 |        89 |       118 |       135 |       146 |       147 |       923 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24356 |
|                    Δ                     |         0 |       -29 |       -58 |       -87 |      -104 |      -115 |      -116 |     23433 |
|              Improvement %               |         0 |        48 |        65 |        74 |        77 |        79 |        79 |     23433 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       923 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23433 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       923 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     23433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23433 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       923 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     23433 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23433 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       923 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24356 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     23433 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     23433 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     29634 |     29655 |     29655 |     29671 |     29704 |     31408 |     31665 |       923 |
|                  jbird                   |       947 |       947 |       947 |       948 |       948 |       948 |      1018 |     24356 |
|                    Δ                     |    -28687 |    -28708 |    -28708 |    -28723 |    -28756 |    -30460 |    -30647 |     23433 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     23433 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       923 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     23433 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23433 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     90084 |     94271 |     96063 |     98879 |    101503 |    116863 |    133541 |      9941 |
|                  jbird                   |      7500 |      8255 |      8375 |      8463 |      8583 |      8959 |     31542 |     84006 |
|                    Δ                     |    -82584 |    -86016 |    -87688 |    -90416 |    -92920 |   -107904 |   -101999 |     74065 |
|              Improvement %               |        92 |        91 |        91 |        91 |        92 |        92 |        76 |     74065 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        92 |        96 |        98 |       101 |       103 |       114 |       135 |      9941 |
|                  jbird                   |         9 |        10 |        10 |        10 |        11 |        11 |        27 |     84006 |
|                    Δ                     |       -83 |       -86 |       -88 |       -91 |       -92 |      -103 |      -108 |     74065 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        90 |        80 |     74065 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        10 |        10 |        10 |         9 |         7 |      9941 |
|                  jbird                   |       133 |       121 |       119 |       118 |       117 |       112 |        32 |     84006 |
|                    Δ                     |       122 |       110 |       109 |       108 |       107 |       103 |        25 |     74065 |
|              Improvement %               |      1109 |      1000 |      1090 |      1080 |      1070 |      1144 |       357 |     74065 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       190 |       346 |       508 |       605 |       661 |       669 |      9941 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84006 |
|                    Δ                     |         0 |      -159 |      -315 |      -477 |      -574 |      -630 |      -638 |     74065 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |     74065 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9941 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     74065 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74065 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9941 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     74065 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74065 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9941 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     74065 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     74065 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9941 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84006 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     74065 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     74065 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2557 |      2574 |      2583 |      2591 |      2605 |      2650 |      2794 |      9941 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     84006 |
|                    Δ                     |     -2352 |     -2369 |     -2378 |     -2386 |     -2400 |     -2440 |     -2549 |     74065 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     74065 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9941 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     74065 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     74065 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7523 |      7803 |      7885 |      7950 |      8073 |      8815 |      8922 |       127 |
|                  jbird                   |       628 |       669 |       677 |       686 |       698 |       768 |      1310 |      1464 |
|                    Δ                     |     -6895 |     -7134 |     -7208 |     -7264 |     -7375 |     -8047 |     -7612 |      1337 |
|              Improvement %               |        92 |        91 |        91 |        91 |        91 |        91 |        85 |      1337 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7529 |      7799 |      7885 |      7946 |      8069 |      8815 |      8925 |       127 |
|                  jbird                   |       630 |       671 |       679 |       688 |       698 |       763 |      1105 |      1464 |
|                    Δ                     |     -6899 |     -7128 |     -7206 |     -7258 |     -7371 |     -8052 |     -7820 |      1337 |
|              Improvement %               |        92 |        91 |        91 |        91 |        91 |        91 |        88 |      1337 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       133 |       128 |       127 |       126 |       124 |       114 |       112 |       127 |
|                  jbird                   |      1592 |      1496 |      1478 |      1458 |      1433 |      1302 |       763 |      1464 |
|                    Δ                     |      1459 |      1368 |      1351 |      1332 |      1309 |      1188 |       651 |      1337 |
|              Improvement %               |      1097 |      1069 |      1064 |      1057 |      1056 |      1042 |       581 |      1337 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        60 |        85 |       113 |       128 |       137 |       138 |       127 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1464 |
|                    Δ                     |        -1 |       -28 |       -53 |       -81 |       -96 |      -105 |      -106 |      1337 |
|              Improvement %               |         3 |        47 |        62 |        72 |        75 |        77 |        77 |      1337 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       127 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1337 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1337 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       127 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1337 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1337 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       127 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1337 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1337 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       127 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1464 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1337 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1337 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       193 |       193 |       193 |       193 |       193 |       202 |       203 |       127 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1464 |
|                    Δ                     |      -177 |      -177 |      -177 |      -177 |      -177 |      -185 |      -186 |      1337 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1337 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       127 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1337 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1337 |

<p>
</details>

