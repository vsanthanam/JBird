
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
|                swiftyjson                |      8786 |      8913 |      9011 |      9101 |      9224 |     10715 |     11498 |       111 |
|                  jbird                   |       836 |       856 |       874 |       899 |       909 |      1078 |      6767 |      1114 |
|                    Δ                     |     -7950 |     -8057 |     -8137 |     -8202 |     -8315 |     -9637 |     -4731 |      1003 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        41 |      1003 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8780 |      8905 |      9011 |      9101 |      9224 |     10715 |     11502 |       111 |
|                  jbird                   |       838 |       858 |       876 |       901 |       911 |      1079 |      1286 |      1114 |
|                    Δ                     |     -7942 |     -8047 |     -8135 |     -8200 |     -8313 |     -9636 |    -10216 |      1003 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |      1003 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       114 |       112 |       111 |       110 |       109 |        93 |        87 |       111 |
|                  jbird                   |      1196 |      1169 |      1144 |      1112 |      1100 |       928 |       148 |      1114 |
|                    Δ                     |      1082 |      1057 |      1033 |      1002 |       991 |       835 |        61 |      1003 |
|              Improvement %               |       949 |       944 |       931 |       911 |       909 |       898 |        70 |      1003 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        86 |       133 |       182 |       211 |       227 |       229 |       111 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |      1114 |
|                    Δ                     |         0 |       -49 |       -96 |      -145 |      -174 |      -190 |      -192 |      1003 |
|              Improvement %               |         0 |        57 |        72 |        80 |        82 |        84 |        84 |      1003 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |      1003 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1003 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |      1003 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1003 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       111 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1114 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1003 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1003 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       111 |
|                  jbird                   |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      1114 |
|                    Δ                     |      -133 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      1003 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      1003 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       249 |       249 |       249 |       249 |       249 |       253 |       253 |       111 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1114 |
|                    Δ                     |      -226 |      -226 |      -226 |      -226 |      -226 |      -230 |      -230 |      1003 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |      1003 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       111 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |      1114 |
|                    Δ                     |      4187 |      4187 |      4187 |      4187 |      4187 |      4187 |      4187 |      1003 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1003 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8772 |      8921 |      9036 |      9150 |      9265 |      9421 |      9553 |       111 |
|                  jbird                   |       973 |       988 |      1012 |      1054 |      1115 |      1148 |      1167 |       960 |
|                    Δ                     |     -7799 |     -7933 |     -8024 |     -8096 |     -8150 |     -8273 |     -8386 |       849 |
|              Improvement %               |        89 |        89 |        89 |        88 |        88 |        88 |        88 |       849 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8765 |      8913 |      9036 |      9150 |      9273 |      9429 |      9549 |       111 |
|                  jbird                   |       974 |       990 |      1009 |      1056 |      1115 |      1150 |      1172 |       960 |
|                    Δ                     |     -7791 |     -7923 |     -8027 |     -8094 |     -8158 |     -8279 |     -8377 |       849 |
|              Improvement %               |        89 |        89 |        89 |        88 |        88 |        88 |        88 |       849 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       114 |       112 |       111 |       109 |       108 |       106 |       105 |       111 |
|                  jbird                   |      1028 |      1012 |       988 |       949 |       897 |       871 |       857 |       960 |
|                    Δ                     |       914 |       900 |       877 |       840 |       789 |       765 |       752 |       849 |
|              Improvement %               |       802 |       804 |       790 |       771 |       731 |       722 |       716 |       849 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        86 |       134 |       183 |       209 |       228 |       228 |       111 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       960 |
|                    Δ                     |         0 |       -49 |       -97 |      -146 |      -172 |      -191 |      -191 |       849 |
|              Improvement %               |         0 |        57 |        72 |        80 |        82 |        84 |        84 |       849 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       849 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       849 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       111 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       960 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       849 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       849 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       111 |
|                  jbird                   |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |       960 |
|                    Δ                     |        64 |        63 |        63 |        63 |        63 |        63 |        63 |       849 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       849 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       248 |       248 |       248 |       248 |       248 |       252 |       252 |       111 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       960 |
|                    Δ                     |      -224 |      -224 |      -224 |      -224 |      -224 |      -228 |      -228 |       849 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       849 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       111 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       960 |
|                    Δ                     |      4187 |      4187 |      4187 |      4187 |      4187 |      4187 |      4187 |       849 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       849 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2207 |      2275 |      2329 |      2404 |      2499 |      2583 |      2670 |       426 |
|                  jbird                   |       213 |       227 |       231 |       242 |       260 |       272 |      6070 |      4152 |
|                    Δ                     |     -1994 |     -2048 |     -2098 |     -2162 |     -2239 |     -2311 |      3400 |      3726 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |      -127 |      3726 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2208 |      2275 |      2327 |      2404 |      2501 |      2578 |      2665 |       426 |
|                  jbird                   |       215 |       228 |       232 |       244 |       262 |       272 |       297 |      4152 |
|                    Δ                     |     -1993 |     -2047 |     -2095 |     -2160 |     -2239 |     -2306 |     -2368 |      3726 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        89 |      3726 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       453 |       440 |       430 |       416 |       400 |       387 |       374 |       426 |
|                  jbird                   |      4688 |      4415 |      4339 |      4127 |      3841 |      3685 |       165 |      4152 |
|                    Δ                     |      4235 |      3975 |      3909 |      3711 |      3441 |      3298 |      -209 |      3726 |
|              Improvement %               |       935 |       903 |       909 |       892 |       860 |       852 |       -56 |      3726 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        79 |       127 |       175 |       204 |       218 |       221 |       426 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4152 |
|                    Δ                     |         0 |       -45 |       -93 |      -141 |      -170 |      -184 |      -187 |      3726 |
|              Improvement %               |         0 |        57 |        73 |        81 |        83 |        84 |        85 |      3726 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       426 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       426 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3726 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       426 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |     -2691 |     -2693 |     -2693 |     -2693 |     -2693 |     -2693 |     -2693 |      3726 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3726 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       426 |
|                  jbird                   |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      4152 |
|                    Δ                     |       -22 |       -23 |       -23 |       -23 |       -23 |       -23 |       -26 |      3726 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      3726 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61999 |     62063 |     62095 |     62095 |     62226 |     63013 |     63089 |       426 |
|                  jbird                   |      5797 |      5800 |      5800 |      5800 |      5800 |      5816 |      5876 |      4152 |
|                    Δ                     |    -56202 |    -56263 |    -56295 |    -56295 |    -56426 |    -57197 |    -57213 |      3726 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |      3726 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       426 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |      1055 |      1055 |      1055 |      1055 |      1055 |      1055 |      1055 |      3726 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3726 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2322 |      2410 |      2482 |      2585 |      2744 |      2890 |      2926 |       397 |
|                  jbird                   |       244 |       258 |       259 |       265 |       280 |       289 |       320 |      3742 |
|                    Δ                     |     -2078 |     -2152 |     -2223 |     -2320 |     -2464 |     -2601 |     -2606 |      3345 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        90 |        89 |      3345 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2324 |      2413 |      2482 |      2587 |      2746 |      2884 |      2928 |       397 |
|                  jbird                   |       246 |       260 |       261 |       268 |       281 |       290 |       311 |      3742 |
|                    Δ                     |     -2078 |     -2153 |     -2221 |     -2319 |     -2465 |     -2594 |     -2617 |      3345 |
|              Improvement %               |        89 |        89 |        89 |        90 |        90 |        90 |        89 |      3345 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       431 |       415 |       403 |       387 |       365 |       346 |       342 |       397 |
|                  jbird                   |      4092 |      3877 |      3855 |      3769 |      3575 |      3461 |      3123 |      3742 |
|                    Δ                     |      3661 |      3462 |      3452 |      3382 |      3210 |      3115 |      2781 |      3345 |
|              Improvement %               |       849 |       834 |       857 |       874 |       879 |       900 |       813 |      3345 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        76 |       122 |       165 |       190 |       208 |       208 |       397 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3742 |
|                    Δ                     |         0 |       -42 |       -88 |      -131 |      -156 |      -174 |      -174 |      3345 |
|              Improvement %               |         0 |        55 |        72 |        79 |        82 |        84 |        84 |      3345 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       397 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3345 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       397 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3345 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       397 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |     -2691 |     -2693 |     -2693 |     -2693 |     -2693 |     -2693 |     -2693 |      3345 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3345 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       397 |
|                  jbird                   |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      3742 |
|                    Δ                     |        27 |        26 |        26 |        26 |        26 |        26 |        23 |      3345 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      3345 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62562 |     62620 |     62652 |     62652 |     62685 |     65733 |     65767 |       397 |
|                  jbird                   |      6047 |      6054 |      6054 |      6054 |      6054 |      6070 |      6145 |      3742 |
|                    Δ                     |    -56515 |    -56566 |    -56598 |    -56598 |    -56631 |    -59663 |    -59622 |      3345 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        91 |      3345 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       397 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |      1055 |      1055 |      1055 |      1055 |      1055 |      1055 |      1055 |      3345 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3345 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4477 |      4555 |      4612 |      4669 |      4723 |      5116 |      5397 |       216 |
|                  jbird                   |       430 |       440 |       446 |       457 |       462 |       482 |       491 |      2209 |
|                    Δ                     |     -4047 |     -4115 |     -4166 |     -4212 |     -4261 |     -4634 |     -4906 |      1993 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        91 |      1993 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4478 |      4555 |      4612 |      4669 |      4727 |      5120 |      5399 |       216 |
|                  jbird                   |       431 |       442 |       447 |       458 |       463 |       478 |       495 |      2209 |
|                    Δ                     |     -4047 |     -4113 |     -4165 |     -4211 |     -4264 |     -4642 |     -4904 |      1993 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        91 |      1993 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       223 |       220 |       217 |       214 |       212 |       196 |       185 |       216 |
|                  jbird                   |      2328 |      2273 |      2245 |      2191 |      2165 |      2077 |      2035 |      2209 |
|                    Δ                     |      2105 |      2053 |      2028 |      1977 |      1953 |      1881 |      1850 |      1993 |
|              Improvement %               |       944 |       933 |       935 |       924 |       921 |       960 |      1000 |      1993 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        82 |       128 |       176 |       205 |       222 |       222 |       216 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2209 |
|                    Δ                     |        -1 |       -47 |       -93 |      -141 |      -170 |      -187 |      -187 |      1993 |
|              Improvement %               |         3 |        57 |        73 |        80 |        83 |        84 |        84 |      1993 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       216 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1993 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1993 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       216 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1993 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1993 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       216 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |     -5331 |     -5333 |     -5333 |     -5333 |     -5333 |     -5333 |     -5333 |      1993 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1993 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       216 |
|                  jbird                   |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2209 |
|                    Δ                     |       -65 |       -66 |       -66 |       -66 |       -66 |       -66 |       -69 |      1993 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      1993 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       125 |       125 |       125 |       125 |       131 |       131 |       216 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      2209 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -119 |      -119 |      1993 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        91 |      1993 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       216 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |      2099 |      2099 |      2099 |      2099 |      2099 |      2099 |      2099 |      1993 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1993 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4518 |      4596 |      4649 |      4706 |      4792 |      5054 |      5119 |       215 |
|                  jbird                   |       491 |       499 |       505 |       526 |       533 |       551 |       579 |      1940 |
|                    Δ                     |     -4027 |     -4097 |     -4144 |     -4180 |     -4259 |     -4503 |     -4540 |      1725 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1725 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4520 |      4592 |      4649 |      4710 |      4792 |      5059 |      5127 |       215 |
|                  jbird                   |       492 |       500 |       507 |       527 |       535 |       547 |       573 |      1940 |
|                    Δ                     |     -4028 |     -4092 |     -4142 |     -4183 |     -4257 |     -4512 |     -4554 |      1725 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1725 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       221 |       218 |       215 |       212 |       209 |       198 |       195 |       215 |
|                  jbird                   |      2038 |      2006 |      1980 |      1903 |      1877 |      1816 |      1727 |      1940 |
|                    Δ                     |      1817 |      1788 |      1765 |      1691 |      1668 |      1618 |      1532 |      1725 |
|              Improvement %               |       822 |       820 |       821 |       798 |       798 |       817 |       786 |      1725 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        82 |       128 |       176 |       205 |       219 |       221 |       215 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1940 |
|                    Δ                     |        -1 |       -47 |       -93 |      -141 |      -170 |      -184 |      -186 |      1725 |
|              Improvement %               |         3 |        57 |        73 |        80 |        83 |        84 |        84 |      1725 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       215 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1725 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1725 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       215 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1725 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1725 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       215 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |     -5331 |     -5333 |     -5333 |     -5333 |     -5333 |     -5333 |     -5333 |      1725 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1725 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       215 |
|                  jbird                   |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      1940 |
|                    Δ                     |        34 |        33 |        33 |        33 |        33 |        33 |        30 |      1725 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1725 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       125 |       125 |       125 |       125 |       130 |       131 |       215 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      1940 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -118 |      -119 |      1725 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        91 |      1725 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       215 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |      2099 |      2099 |      2099 |      2099 |      2099 |      2099 |      2099 |      1725 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1725 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     46822 |     47022 |     47251 |     47710 |     47809 |     47994 |     47994 |        22 |
|                  jbird                   |      4292 |      4375 |      4542 |      4727 |      4780 |      4911 |      5070 |       219 |
|                    Δ                     |    -42530 |    -42647 |    -42709 |    -42983 |    -43029 |    -43083 |    -42924 |       197 |
|              Improvement %               |        91 |        91 |        90 |        90 |        90 |        90 |        89 |       197 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     46797 |     46989 |     47251 |     47677 |     47776 |     47969 |     47969 |        22 |
|                  jbird                   |      4294 |      4379 |      4547 |      4731 |      4780 |      4903 |      5073 |       219 |
|                    Δ                     |    -42503 |    -42610 |    -42704 |    -42946 |    -42996 |    -43066 |    -42896 |       197 |
|              Improvement %               |        91 |        91 |        90 |        90 |        90 |        90 |        89 |       197 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        22 |
|                  jbird                   |       233 |       229 |       220 |       212 |       209 |       204 |       197 |       219 |
|                    Δ                     |       212 |       208 |       199 |       191 |       188 |       183 |       176 |       197 |
|              Improvement %               |      1010 |       990 |       948 |       910 |       895 |       871 |       838 |       197 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        60 |       104 |       147 |       199 |       225 |       242 |       242 |        22 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       219 |
|                    Δ                     |       -11 |       -53 |       -96 |      -148 |      -174 |      -191 |      -191 |       197 |
|              Improvement %               |        18 |        51 |        65 |        74 |        77 |        79 |        79 |       197 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       197 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       197 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       219 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       197 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       197 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        22 |        22 |        22 |        22 |        22 |        22 |        22 |       219 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       197 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       197 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1259 |      1259 |      1259 |      1259 |      1259 |      1260 |      1260 |        22 |
|                  jbird                   |       115 |       115 |       115 |       115 |       115 |       115 |       115 |       219 |
|                    Δ                     |     -1144 |     -1144 |     -1144 |     -1144 |     -1144 |     -1145 |     -1145 |       197 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |       197 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       219 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       197 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       197 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45411 |     45646 |     45941 |     46170 |     46301 |     47124 |     47124 |        22 |
|                  jbird                   |      4885 |      4952 |      5038 |      5140 |      5243 |      5382 |      5408 |       198 |
|                    Δ                     |    -40526 |    -40694 |    -40903 |    -41030 |    -41058 |    -41742 |    -41716 |       176 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       176 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45406 |     45613 |     45941 |     46170 |     46301 |     47102 |     47102 |        22 |
|                  jbird                   |      4886 |      4956 |      5038 |      5136 |      5247 |      5378 |      5408 |       198 |
|                    Δ                     |    -40520 |    -40657 |    -40903 |    -41034 |    -41054 |    -41724 |    -41694 |       176 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       176 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        22 |        21 |        21 |        22 |
|                  jbird                   |       205 |       202 |       199 |       195 |       191 |       186 |       185 |       198 |
|                    Δ                     |       183 |       180 |       177 |       173 |       169 |       165 |       164 |       176 |
|              Improvement %               |       832 |       818 |       805 |       786 |       768 |       786 |       781 |       176 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        60 |       104 |       147 |       199 |       225 |       243 |       243 |        22 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       198 |
|                    Δ                     |       -11 |       -53 |       -96 |      -148 |      -174 |      -192 |      -192 |       176 |
|              Improvement %               |        18 |        51 |        65 |        74 |        77 |        79 |        79 |       176 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       198 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       176 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       176 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1239 |      1239 |      1239 |      1240 |      1240 |      1240 |      1240 |        22 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       121 |       198 |
|                    Δ                     |     -1119 |     -1119 |     -1119 |     -1120 |     -1120 |     -1120 |     -1119 |       176 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       176 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       198 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       176 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       176 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       588 |       602 |       609 |       625 |       645 |       692 |       824 |      1610 |
|                  jbird                   |        56 |        57 |        59 |        59 |        61 |        66 |        94 |     16101 |
|                    Δ                     |      -532 |      -545 |      -550 |      -566 |      -584 |      -626 |      -730 |     14491 |
|              Improvement %               |        90 |        91 |        90 |        91 |        91 |        90 |        89 |     14491 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       590 |       604 |       611 |       626 |       647 |       698 |       827 |      1610 |
|                  jbird                   |        57 |        59 |        60 |        61 |        62 |        69 |        84 |     16101 |
|                    Δ                     |      -533 |      -545 |      -551 |      -565 |      -585 |      -629 |      -743 |     14491 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     14491 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1699 |      1662 |      1642 |      1601 |      1550 |      1446 |      1213 |      1610 |
|                  jbird                   |     17937 |     17439 |     17055 |     16879 |     16511 |     15135 |     10648 |     16101 |
|                    Δ                     |     16238 |     15777 |     15413 |     15278 |     14961 |     13689 |      9435 |     14491 |
|              Improvement %               |       956 |       949 |       939 |       954 |       965 |       947 |       778 |     14491 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        81 |       127 |       174 |       200 |       217 |       220 |      1610 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     16101 |
|                    Δ                     |         0 |       -47 |       -93 |      -140 |      -166 |      -183 |      -186 |     14491 |
|              Improvement %               |         0 |        58 |        73 |        80 |        83 |        84 |        85 |     14491 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1610 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     14491 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14491 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1610 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     14491 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14491 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1610 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |      -710 |      -710 |      -710 |      -710 |      -710 |      -710 |      -712 |     14491 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |     14491 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1610 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     16101 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |         6 |     14491 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -2 |     14491 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16318 |     16351 |     16359 |     16376 |     16392 |     17138 |     17165 |      1610 |
|                  jbird                   |      1484 |      1485 |      1486 |      1486 |      1486 |      1493 |      1521 |     16101 |
|                    Δ                     |    -14834 |    -14866 |    -14873 |    -14890 |    -14906 |    -15645 |    -15644 |     14491 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |     14491 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1610 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |       271 |       271 |       271 |       271 |       271 |       271 |       271 |     14491 |
|              Improvement %               |       -67 |       -67 |       -67 |       -67 |       -67 |       -67 |       -67 |     14491 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       556 |       572 |       584 |       591 |       600 |       636 |       673 |      1702 |
|                  jbird                   |        61 |        65 |        67 |        68 |        69 |        76 |       100 |     14210 |
|                    Δ                     |      -495 |      -507 |      -517 |      -523 |      -531 |      -560 |      -573 |     12508 |
|              Improvement %               |        89 |        89 |        89 |        88 |        88 |        88 |        85 |     12508 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       557 |       574 |       585 |       592 |       600 |       638 |       675 |      1702 |
|                  jbird                   |        62 |        67 |        69 |        70 |        71 |        78 |        93 |     14210 |
|                    Δ                     |      -495 |      -507 |      -516 |      -522 |      -529 |      -560 |      -582 |     12508 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        86 |     12508 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1799 |      1749 |      1714 |      1694 |      1668 |      1572 |      1486 |      1702 |
|                  jbird                   |     16427 |     15319 |     14911 |     14695 |     14535 |     13191 |     10013 |     14210 |
|                    Δ                     |     14628 |     13570 |     13197 |     13001 |     12867 |     11619 |      8527 |     12508 |
|              Improvement %               |       813 |       776 |       770 |       767 |       771 |       739 |       574 |     12508 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        82 |       130 |       180 |       212 |       230 |       230 |      1702 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14210 |
|                    Δ                     |         0 |       -48 |       -96 |      -146 |      -178 |      -196 |      -196 |     12508 |
|              Improvement %               |         0 |        59 |        74 |        81 |        84 |        85 |        85 |     12508 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1702 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12508 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12508 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1702 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12508 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12508 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1702 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |      -710 |      -710 |      -710 |      -710 |      -710 |      -710 |      -712 |     12508 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |     12508 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1702 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     14210 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |         6 |     12508 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -2 |     12508 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15544 |     15573 |     15589 |     15598 |     15614 |     16359 |     16415 |      1702 |
|                  jbird                   |      1547 |      1548 |      1548 |      1548 |      1548 |      1559 |      1578 |     14210 |
|                    Δ                     |    -13997 |    -14025 |    -14041 |    -14050 |    -14066 |    -14800 |    -14837 |     12508 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     12508 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1702 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |       271 |       271 |       271 |       271 |       271 |       271 |       271 |     12508 |
|              Improvement %               |       -67 |       -67 |       -67 |       -67 |       -67 |       -67 |       -67 |     12508 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2557 |      2679 |      2712 |      2734 |      2757 |      2945 |      2982 |       369 |
|                  jbird                   |        50 |        56 |        57 |        59 |        60 |        72 |       256 |     16419 |
|                    Δ                     |     -2507 |     -2623 |     -2655 |     -2675 |     -2697 |     -2873 |     -2726 |     16050 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        91 |     16050 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2562 |      2683 |      2712 |      2736 |      2759 |      2949 |      2984 |       369 |
|                  jbird                   |        52 |        57 |        59 |        60 |        62 |        71 |       263 |     16419 |
|                    Δ                     |     -2510 |     -2626 |     -2653 |     -2676 |     -2697 |     -2878 |     -2721 |     16050 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        91 |     16050 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       391 |       373 |       369 |       366 |       363 |       340 |       335 |       369 |
|                  jbird                   |     19900 |     17983 |     17535 |     17087 |     16623 |     13847 |      3899 |     16419 |
|                    Δ                     |     19509 |     17610 |     17166 |     16721 |     16260 |     13507 |      3564 |     16050 |
|              Improvement %               |      4990 |      4721 |      4652 |      4569 |      4479 |      3973 |      1064 |     16050 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        42 |        49 |        57 |        61 |        64 |        64 |       369 |
|                  jbird                   |        33 |        34 |        35 |        35 |        35 |        35 |        35 |     16419 |
|                    Δ                     |         0 |        -8 |       -14 |       -22 |       -26 |       -29 |       -29 |     16050 |
|              Improvement %               |         0 |        19 |        29 |        39 |        43 |        45 |        45 |     16050 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       369 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     16050 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16050 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       369 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     16050 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16050 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       369 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -11 |     16050 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        58 |     16050 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       369 |
|                  jbird                   |       551 |       551 |       551 |       551 |       551 |       551 |       551 |     16419 |
|                    Δ                     |      -439 |      -439 |      -439 |      -439 |      -439 |      -439 |      -443 |     16050 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        45 |     16050 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     77257 |     77332 |     77332 |     77332 |     77398 |     82182 |     82442 |       369 |
|                  jbird                   |      1586 |      1586 |      1586 |      1586 |      1586 |      1602 |      1865 |     16419 |
|                    Δ                     |    -75671 |    -75746 |    -75746 |    -75746 |    -75812 |    -80580 |    -80577 |     16050 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     16050 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       369 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |     16050 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |     16050 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     59499 |     60326 |     60490 |     60555 |     60817 |     60958 |     60958 |        17 |
|                  jbird                   |      3502 |      3572 |      3668 |      3717 |      3764 |      3869 |      3911 |       274 |
|                    Δ                     |    -55997 |    -56754 |    -56822 |    -56838 |    -57053 |    -57089 |    -57047 |       257 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       257 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     59466 |     60293 |     60457 |     60522 |     60785 |     60933 |     60933 |        17 |
|                  jbird                   |      3503 |      3572 |      3668 |      3719 |      3766 |      3860 |      3904 |       274 |
|                    Δ                     |    -55963 |    -56721 |    -56789 |    -56803 |    -57019 |    -57073 |    -57029 |       257 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       257 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        16 |        16 |        16 |        17 |
|                  jbird                   |       286 |       280 |       273 |       269 |       266 |       258 |       256 |       274 |
|                    Δ                     |       269 |       263 |       256 |       252 |       250 |       242 |       240 |       257 |
|              Improvement %               |      1582 |      1547 |      1506 |      1482 |      1562 |      1512 |      1500 |       257 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        59 |        94 |       128 |       162 |       188 |       197 |       197 |        17 |
|                  jbird                   |        42 |        44 |        44 |        44 |        44 |        44 |        44 |       274 |
|                    Δ                     |       -17 |       -50 |       -84 |      -118 |      -144 |      -153 |      -153 |       257 |
|              Improvement %               |        29 |        53 |        66 |        73 |        77 |        78 |        78 |       257 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        17 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       257 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        17 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       257 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        17 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       257 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       257 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        17 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       274 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       257 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       257 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1742 |      1743 |      1743 |      1743 |      1743 |      1743 |      1743 |        17 |
|                  jbird                   |       115 |       116 |       116 |       116 |       116 |       116 |       116 |       274 |
|                    Δ                     |     -1627 |     -1627 |     -1627 |     -1627 |     -1627 |     -1627 |     -1627 |       257 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       257 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        17 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       257 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       257 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       137 |       147 |       149 |       150 |       153 |       172 |       198 |      6532 |
|                  jbird                   |        21 |        22 |        23 |        23 |        24 |        26 |        53 |     38148 |
|                    Δ                     |      -116 |      -125 |      -126 |      -127 |      -129 |      -146 |      -145 |     31616 |
|              Improvement %               |        85 |        85 |        85 |        85 |        84 |        85 |        73 |     31616 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       139 |       149 |       151 |       152 |       155 |       166 |       199 |      6532 |
|                  jbird                   |        22 |        24 |        24 |        25 |        26 |        28 |        51 |     38148 |
|                    Δ                     |      -117 |      -125 |      -127 |      -127 |      -129 |      -138 |      -148 |     31616 |
|              Improvement %               |        84 |        84 |        84 |        84 |        83 |        83 |        74 |     31616 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7295 |      6791 |      6727 |      6655 |      6539 |      5811 |      5059 |      6532 |
|                  jbird                   |     48291 |     44543 |     44127 |     42879 |     41759 |     38719 |     19032 |     38148 |
|                    Δ                     |     40996 |     37752 |     37400 |     36224 |     35220 |     32908 |     13973 |     31616 |
|              Improvement %               |       562 |       556 |       556 |       544 |       539 |       566 |       276 |     31616 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        45 |        57 |        69 |        76 |        81 |        81 |      6532 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     38148 |
|                    Δ                     |         0 |       -12 |       -24 |       -36 |       -43 |       -48 |       -48 |     31616 |
|              Improvement %               |         0 |        27 |        42 |        52 |        57 |        59 |        59 |     31616 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6532 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     31616 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31616 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6532 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     31616 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31616 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6532 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |      -287 |      -287 |      -287 |      -287 |      -287 |      -287 |      -290 |     31616 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     31616 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6532 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     38148 |
|                    Δ                     |       200 |       200 |       200 |       200 |       200 |       200 |       196 |     31616 |
|              Improvement %               |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      -288 |     31616 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3050 |      3052 |      3052 |      3060 |      3060 |      3164 |      3235 |      6532 |
|                  jbird                   |       578 |       579 |       579 |       579 |       579 |       588 |       613 |     38148 |
|                    Δ                     |     -2472 |     -2473 |     -2473 |     -2481 |     -2481 |     -2576 |     -2622 |     31616 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     31616 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6532 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |     31616 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     31616 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8579 |      8815 |      8888 |      8954 |      9044 |      9552 |     10882 |       113 |
|                  jbird                   |      1168 |      1198 |      1220 |      1264 |      1289 |      1394 |      1498 |       808 |
|                    Δ                     |     -7411 |     -7617 |     -7668 |     -7690 |     -7755 |     -8158 |     -9384 |       695 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        85 |        86 |       695 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8572 |      8815 |      8888 |      8954 |      9036 |      9552 |     10877 |       113 |
|                  jbird                   |      1170 |      1200 |      1221 |      1265 |      1290 |      1400 |      1501 |       808 |
|                    Δ                     |     -7402 |     -7615 |     -7667 |     -7689 |     -7746 |     -8152 |     -9376 |       695 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        85 |        86 |       695 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       117 |       113 |       113 |       112 |       111 |       105 |        92 |       113 |
|                  jbird                   |       856 |       835 |       820 |       791 |       776 |       718 |       668 |       808 |
|                    Δ                     |       739 |       722 |       707 |       679 |       665 |       613 |       576 |       695 |
|              Improvement %               |       632 |       639 |       626 |       606 |       599 |       584 |       626 |       695 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        68 |       100 |       130 |       149 |       161 |       162 |       113 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       808 |
|                    Δ                     |         0 |       -30 |       -62 |       -92 |      -111 |      -123 |      -124 |       695 |
|              Improvement %               |         0 |        44 |        62 |        71 |        74 |        76 |        77 |       695 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    877408 |    877567 |    877567 |    877567 |    877567 |    877567 |    877568 |       113 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |   -877408 |   -877567 |   -877567 |   -877567 |   -877567 |   -877567 |   -877568 |       695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9368 |      9370 |      9370 |      9370 |      9370 |      9370 |      9370 |       113 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |     -9368 |     -9370 |     -9370 |     -9370 |     -9370 |     -9370 |     -9370 |       695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14422 |     14423 |     14423 |     14423 |     14423 |     14423 |     14424 |       113 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |     -8753 |     -8754 |     -8754 |     -8754 |     -8754 |     -8754 |     -8755 |       695 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |       695 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4740 |      4740 |      4740 |      4740 |      4740 |      4740 |      4740 |       113 |
|                  jbird                   |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |       808 |
|                    Δ                     |       164 |       164 |       164 |       164 |       164 |       164 |       164 |       695 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       695 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       228 |       229 |       229 |       229 |       229 |       240 |       240 |       113 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        26 |       808 |
|                    Δ                     |      -203 |      -204 |      -204 |      -204 |      -204 |      -215 |      -214 |       695 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       695 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5054 |      5054 |      5054 |      5054 |      5054 |      5054 |      5054 |       113 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |       615 |       615 |       615 |       615 |       615 |       615 |       615 |       695 |
|              Improvement %               |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       695 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2906 |      2980 |      3017 |      3054 |      3084 |      3160 |      3288 |       331 |
|                  jbird                   |       287 |       313 |       324 |       335 |       349 |       413 |       504 |      3023 |
|                    Δ                     |     -2619 |     -2667 |     -2693 |     -2719 |     -2735 |     -2747 |     -2784 |      2692 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        87 |        85 |      2692 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2908 |      2982 |      3017 |      3054 |      3086 |      3166 |      3291 |       331 |
|                  jbird                   |       288 |       314 |       325 |       337 |       349 |       415 |       497 |      3023 |
|                    Δ                     |     -2620 |     -2668 |     -2692 |     -2717 |     -2737 |     -2751 |     -2794 |      2692 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        87 |        85 |      2692 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       344 |       336 |       332 |       328 |       324 |       317 |       304 |       331 |
|                  jbird                   |      3488 |      3201 |      3093 |      2983 |      2867 |      2421 |      1982 |      3023 |
|                    Δ                     |      3144 |      2865 |      2761 |      2655 |      2543 |      2104 |      1678 |      2692 |
|              Improvement %               |       914 |       853 |       832 |       809 |       785 |       664 |       552 |      2692 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        57 |        79 |       103 |       116 |       124 |       126 |       331 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      3023 |
|                    Δ                     |         0 |       -23 |       -45 |       -69 |       -82 |       -90 |       -92 |      2692 |
|              Improvement %               |         0 |        40 |        57 |        67 |        71 |        73 |        73 |      2692 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |       331 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      2692 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2692 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1443 |       331 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1443 |      2692 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2692 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     22228 |     22231 |     22231 |     22231 |     22231 |     22231 |     22231 |       331 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |    -21320 |    -21323 |    -21323 |    -21323 |    -21323 |    -21323 |    -21323 |      2692 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2692 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1128 |      1128 |      1128 |      1128 |      1128 |      1128 |      1132 |       331 |
|                  jbird                   |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      3023 |
|                    Δ                     |      -116 |      -116 |      -116 |      -116 |      -116 |      -116 |      -120 |      2692 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        11 |      2692 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     70507 |     70582 |     70582 |     70648 |     70648 |     71161 |     71161 |       331 |
|                  jbird                   |      6981 |      6984 |      6984 |      6984 |      6984 |      7000 |      7066 |      3023 |
|                    Δ                     |    -63526 |    -63598 |    -63598 |    -63664 |    -63664 |    -64161 |    -64095 |      2692 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      2692 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     20788 |     20788 |     20788 |     20788 |     20788 |     20788 |     20788 |       331 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |    -19880 |    -19880 |    -19880 |    -19880 |    -19880 |    -19880 |    -19880 |      2692 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2692 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10703 |     11076 |     11264 |     11461 |     11600 |     11795 |     11795 |        89 |
|                  jbird                   |      1493 |      1514 |      1532 |      1546 |      1562 |      1657 |      1745 |       650 |
|                    Δ                     |     -9210 |     -9562 |     -9732 |     -9915 |    -10038 |    -10138 |    -10050 |       561 |
|              Improvement %               |        86 |        86 |        86 |        87 |        87 |        86 |        85 |       561 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10699 |     11076 |     11256 |     11461 |     11600 |     11800 |     11800 |        89 |
|                  jbird                   |      1494 |      1517 |      1532 |      1547 |      1562 |      1658 |      1737 |       650 |
|                    Δ                     |     -9205 |     -9559 |     -9724 |     -9914 |    -10038 |    -10142 |    -10063 |       561 |
|              Improvement %               |        86 |        86 |        86 |        87 |        87 |        86 |        85 |       561 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        93 |        90 |        89 |        87 |        86 |        85 |        85 |        89 |
|                  jbird                   |       670 |       660 |       653 |       647 |       640 |       604 |       573 |       650 |
|                    Δ                     |       577 |       570 |       564 |       560 |       554 |       519 |       488 |       561 |
|              Improvement %               |       620 |       633 |       634 |       644 |       644 |       611 |       574 |       561 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        61 |        83 |       106 |       121 |       130 |       130 |        89 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       650 |
|                    Δ                     |         0 |       -24 |       -46 |       -69 |       -84 |       -93 |       -93 |       561 |
|              Improvement %               |         0 |        39 |        55 |        65 |        69 |        72 |        72 |       561 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    830672 |    830800 |    830800 |    830800 |    830800 |    830800 |    830800 |        89 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |   -830672 |   -830800 |   -830800 |   -830800 |   -830800 |   -830800 |   -830800 |       561 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9291 |      9292 |      9292 |      9292 |      9292 |      9292 |      9292 |        89 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |     -9291 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |       561 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15401 |     15402 |     15402 |     15402 |     15402 |     15402 |     15402 |        89 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |     -7324 |     -7325 |     -7325 |     -7325 |     -7325 |     -7325 |     -7325 |       561 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       561 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4959 |      4959 |      4959 |      4959 |      4959 |      4959 |      4959 |        89 |
|                  jbird                   |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |       650 |
|                    Δ                     |     -1584 |     -1584 |     -1584 |     -1584 |     -1584 |     -1584 |     -1584 |       561 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       561 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       261 |       261 |       261 |       261 |       261 |       269 |       269 |        89 |
|                  jbird                   |        29 |        29 |        29 |        29 |        29 |        30 |        30 |       650 |
|                    Δ                     |      -232 |      -232 |      -232 |      -232 |      -232 |      -239 |      -239 |       561 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       561 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6110 |      6110 |      6110 |      6110 |      6110 |      6110 |      6110 |        89 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |      1967 |      1967 |      1967 |      1967 |      1967 |      1967 |      1967 |       561 |
|              Improvement %               |       -32 |       -32 |       -32 |       -32 |       -32 |       -32 |       -32 |       561 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1533 |      1626 |      1659 |      1716 |      1764 |      1927 |      2848 |       596 |
|                  jbird                   |        35 |        39 |        39 |        41 |        41 |        47 |        73 |     23207 |
|                    Δ                     |     -1498 |     -1587 |     -1620 |     -1675 |     -1723 |     -1880 |     -2775 |     22611 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |     22611 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1535 |      1625 |      1659 |      1714 |      1766 |      1930 |      2373 |       596 |
|                  jbird                   |        37 |        41 |        41 |        42 |        43 |        49 |        74 |     23207 |
|                    Δ                     |     -1498 |     -1584 |     -1618 |     -1672 |     -1723 |     -1881 |     -2299 |     22611 |
|              Improvement %               |        98 |        97 |        98 |        98 |        98 |        97 |        97 |     22611 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       652 |       615 |       603 |       583 |       567 |       519 |       351 |       596 |
|                  jbird                   |     28504 |     25679 |     25407 |     24703 |     24527 |     21327 |     13730 |     23207 |
|                    Δ                     |     27852 |     25064 |     24804 |     24120 |     23960 |     20808 |     13379 |     22611 |
|              Improvement %               |      4272 |      4075 |      4113 |      4137 |      4226 |      4009 |      3812 |     22611 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        47 |        60 |        72 |        80 |        85 |        86 |       596 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     23207 |
|                    Δ                     |         0 |       -14 |       -27 |       -39 |       -47 |       -52 |       -53 |     22611 |
|              Improvement %               |         0 |        30 |        45 |        54 |        59 |        61 |        62 |     22611 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       596 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     22611 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22611 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       596 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     22611 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22611 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       596 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |      -809 |      -809 |      -809 |      -809 |      -809 |      -809 |      -811 |     22611 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     22611 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       596 |
|                  jbird                   |       317 |       317 |       317 |       317 |       317 |       317 |       317 |     23207 |
|                    Δ                     |      -258 |      -258 |      -258 |      -258 |      -258 |      -258 |      -262 |     22611 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     22611 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     48779 |     48824 |     48824 |     48824 |     48857 |     51675 |     51896 |       596 |
|                  jbird                   |      1040 |      1040 |      1040 |      1040 |      1040 |      1043 |      1182 |     23207 |
|                    Δ                     |    -47739 |    -47784 |    -47784 |    -47784 |    -47817 |    -50632 |    -50714 |     22611 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     22611 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       596 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |     22611 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |     22611 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1069 |      1111 |      1132 |      1147 |      1164 |      1255 |      1315 |       881 |
|                  jbird                   |        24 |        26 |        27 |        27 |        28 |        30 |        72 |     33009 |
|                    Δ                     |     -1045 |     -1085 |     -1105 |     -1120 |     -1136 |     -1225 |     -1243 |     32128 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        95 |     32128 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1071 |      1112 |      1134 |      1147 |      1165 |      1257 |      1309 |       881 |
|                  jbird                   |        26 |        28 |        29 |        29 |        29 |        32 |        71 |     33009 |
|                    Δ                     |     -1045 |     -1084 |     -1105 |     -1118 |     -1136 |     -1225 |     -1238 |     32128 |
|              Improvement %               |        98 |        97 |        97 |        97 |        98 |        97 |        95 |     32128 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       935 |       900 |       884 |       873 |       859 |       797 |       760 |       881 |
|                  jbird                   |     40957 |     37919 |     37119 |     36767 |     36159 |     33663 |     13905 |     33009 |
|                    Δ                     |     40022 |     37019 |     36235 |     35894 |     35300 |     32866 |     13145 |     32128 |
|              Improvement %               |      4280 |      4113 |      4099 |      4112 |      4109 |      4124 |      1730 |     32128 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        60 |        89 |       118 |       134 |       144 |       144 |       881 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     33009 |
|                    Δ                     |         0 |       -27 |       -56 |       -85 |      -101 |      -111 |      -111 |     32128 |
|              Improvement %               |         0 |        45 |        63 |        72 |        75 |        77 |        77 |     32128 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       881 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     32128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32128 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       881 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     32128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32128 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       881 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |     -2669 |     -2669 |     -2669 |     -2669 |     -2669 |     -2669 |     -2671 |     32128 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     32128 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       881 |
|                  jbird                   |       198 |       198 |       198 |       198 |       198 |       198 |       198 |     33009 |
|                    Δ                     |      -170 |      -170 |      -170 |      -170 |      -170 |      -170 |      -174 |     32128 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        47 |     32128 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     30524 |     30540 |     30556 |     30556 |     30573 |     32178 |     32268 |       881 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       737 |     33009 |
|                    Δ                     |    -29842 |    -29858 |    -29874 |    -29874 |    -29891 |    -31496 |    -31531 |     32128 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     32128 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       881 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |      -581 |      -581 |      -581 |      -581 |      -581 |      -581 |      -581 |     32128 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     32128 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     20166 |     20799 |     21087 |     21583 |     22463 |     25295 |     67667 |     40413 |
|                  jbird                   |      5416 |      5627 |      5711 |      5751 |      5875 |      6295 |     33750 |    111915 |
|                    Δ                     |    -14750 |    -15172 |    -15376 |    -15832 |    -16588 |    -19000 |    -33917 |     71502 |
|              Improvement %               |        73 |        73 |        73 |        73 |        74 |        75 |        50 |     71502 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21792 |     22463 |     22751 |     23263 |     24127 |     27423 |     69250 |     40413 |
|                  jbird                   |      6959 |      7251 |      7335 |      7375 |      7503 |      8127 |     32292 |    111915 |
|                    Δ                     |    -14833 |    -15212 |    -15416 |    -15888 |    -16624 |    -19296 |    -36958 |     71502 |
|              Improvement %               |        68 |        68 |        68 |        68 |        69 |        70 |        53 |     71502 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        50 |        48 |        47 |        46 |        45 |        40 |        15 |     40413 |
|                  jbird                   |       185 |       178 |       175 |       174 |       170 |       159 |        30 |    111915 |
|                    Δ                     |       135 |       130 |       128 |       128 |       125 |       119 |        15 |     71502 |
|              Improvement %               |       270 |       271 |       272 |       278 |       278 |       298 |       100 |     71502 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        56 |        80 |       103 |       118 |       126 |       127 |     40413 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    111915 |
|                    Δ                     |         0 |       -23 |       -47 |       -70 |       -85 |       -93 |       -94 |     71502 |
|              Improvement %               |         0 |        41 |        59 |        68 |        72 |        74 |        74 |     71502 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1792 |      1792 |      1792 |      1792 |      1792 |      1792 |      5888 |     40413 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -5888 |     71502 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     71502 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        24 |     40413 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -24 |     71502 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     71502 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        43 |        43 |        43 |        43 |        43 |        43 |        46 |     40413 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         4 |     71502 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        -9 |     71502 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        19 |        19 |        19 |        19 |        19 |        19 |        23 |     40413 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |    111915 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        11 |     71502 |
|              Improvement %               |       -79 |       -79 |       -79 |       -79 |       -79 |       -79 |       -48 |     71502 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       510 |       510 |       511 |       511 |       519 |       538 |       681 |     40413 |
|                  jbird                   |       139 |       139 |       139 |       139 |       139 |       140 |       158 |    111915 |
|                    Δ                     |      -371 |      -371 |      -372 |      -372 |      -380 |      -398 |      -523 |     71502 |
|              Improvement %               |        73 |        73 |        73 |        73 |        73 |        74 |        77 |     71502 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        20 |        20 |        20 |        20 |        20 |        20 |        22 |     40413 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        30 |        30 |        30 |        30 |        30 |        30 |        28 |     71502 |
|              Improvement %               |      -150 |      -150 |      -150 |      -150 |      -150 |      -150 |      -127 |     71502 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     89916 |     98623 |    100927 |    103551 |    107583 |    125055 |    145625 |      9484 |
|                  jbird                   |      7417 |      8003 |      8043 |      8167 |      8335 |      8751 |     38167 |     88308 |
|                    Δ                     |    -82499 |    -90620 |    -92884 |    -95384 |    -99248 |   -116304 |   -107458 |     78824 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        93 |        74 |     78824 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     91542 |    100351 |    102591 |    105343 |    109439 |    122303 |    147334 |      9484 |
|                  jbird                   |      8916 |      9583 |      9671 |      9799 |      9959 |     10543 |     39749 |     88308 |
|                    Δ                     |    -82626 |    -90768 |    -92920 |    -95544 |    -99480 |   -111760 |   -107585 |     78824 |
|              Improvement %               |        90 |        90 |        91 |        91 |        91 |        91 |        73 |     78824 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     11121 |     10151 |      9919 |      9663 |      9303 |      8003 |      6867 |      9484 |
|                  jbird                   |    134825 |    125055 |    124351 |    122495 |    119999 |    114303 |     26201 |     88308 |
|                    Δ                     |    123704 |    114904 |    114432 |    112832 |    110696 |    106300 |     19334 |     78824 |
|              Improvement %               |      1112 |      1132 |      1154 |      1168 |      1190 |      1328 |       282 |     78824 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |       182 |       334 |       487 |       580 |       641 |       641 |      9484 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     88308 |
|                    Δ                     |         0 |      -148 |      -300 |      -453 |      -546 |      -607 |      -607 |     78824 |
|              Improvement %               |         0 |        81 |        90 |        93 |        94 |        95 |        95 |     78824 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9484 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     78824 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78824 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9484 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     78824 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78824 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9484 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       -11 |     78824 |
|              Improvement %               |         9 |         9 |         9 |         9 |         9 |         9 |        12 |     78824 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9484 |
|                  jbird                   |       191 |       191 |       191 |       191 |       191 |       191 |       191 |     88308 |
|                    Δ                     |       118 |       118 |       118 |       118 |       118 |       118 |       114 |     78824 |
|              Improvement %               |      -162 |      -162 |      -162 |      -162 |      -162 |      -162 |      -148 |     78824 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2508 |      2525 |      2533 |      2542 |      2552 |      2693 |      2755 |      9484 |
|                  jbird                   |       203 |       203 |       203 |       203 |       203 |       203 |       246 |     88308 |
|                    Δ                     |     -2305 |     -2322 |     -2330 |     -2339 |     -2349 |     -2490 |     -2509 |     78824 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     78824 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9484 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     78824 |
|              Improvement %               |      -900 |      -900 |      -900 |      -900 |      -900 |      -900 |      -900 |     78824 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     20452 |     20840 |     21266 |     21578 |     21692 |     22315 |     22315 |        48 |
|                  jbird                   |      1800 |      1848 |      1873 |      1918 |      1963 |      2023 |      2086 |       529 |
|                    Δ                     |    -18652 |    -18992 |    -19393 |    -19660 |    -19729 |    -20292 |    -20229 |       481 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |       481 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     20442 |     20824 |     21266 |     21561 |     21676 |     22304 |     22304 |        48 |
|                  jbird                   |      1801 |      1850 |      1874 |      1920 |      1966 |      2023 |      2079 |       529 |
|                    Δ                     |    -18641 |    -18974 |    -19392 |    -19641 |    -19710 |    -20281 |    -20225 |       481 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |       481 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        49 |        48 |        47 |        46 |        46 |        45 |        45 |        48 |
|                  jbird                   |       556 |       541 |       534 |       521 |       510 |       494 |       479 |       529 |
|                    Δ                     |       507 |       493 |       487 |       475 |       464 |       449 |       434 |       481 |
|              Improvement %               |      1035 |      1027 |      1036 |      1033 |      1009 |       998 |       964 |       481 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        42 |        61 |        82 |       102 |       116 |       123 |       123 |        48 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       529 |
|                    Δ                     |        -3 |       -20 |       -41 |       -61 |       -75 |       -82 |       -82 |       481 |
|              Improvement %               |         7 |        33 |        50 |        60 |        65 |        67 |        67 |       481 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1335360 |   1335520 |   1335520 |   1335520 |   1335520 |   1335520 |   1335520 |        48 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |  -1335360 |  -1335520 |  -1335520 |  -1335520 |  -1335520 |  -1335520 |  -1335520 |       481 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       481 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15130 |     15132 |     15132 |     15132 |     15132 |     15132 |     15132 |        48 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |    -15130 |    -15132 |    -15132 |    -15132 |    -15132 |    -15132 |    -15132 |       481 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       481 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        44 |        44 |        44 |        44 |        44 |        44 |        44 |        48 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       529 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       481 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       481 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10637 |     10637 |     10637 |     10637 |     10637 |     10637 |     10637 |        48 |
|                  jbird                   |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |       529 |
|                    Δ                     |     -3059 |     -3059 |     -3059 |     -3059 |     -3059 |     -3059 |     -3059 |       481 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |       481 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       540 |       541 |       541 |       541 |       541 |       547 |       547 |        48 |
|                  jbird                   |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       529 |
|                    Δ                     |      -498 |      -499 |      -499 |      -499 |      -499 |      -505 |      -505 |       481 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |       481 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        48 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       529 |
|                    Δ                     |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       481 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       481 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7887 |      8081 |      8249 |      8368 |      8454 |      8872 |      8940 |       122 |
|                  jbird                   |       593 |       617 |       621 |       626 |       645 |       666 |       734 |      1593 |
|                    Δ                     |     -7294 |     -7464 |     -7628 |     -7742 |     -7809 |     -8206 |     -8206 |      1471 |
|              Improvement %               |        92 |        92 |        92 |        93 |        92 |        92 |        92 |      1471 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7893 |      8081 |      8245 |      8364 |      8454 |      8872 |      8943 |       122 |
|                  jbird                   |       595 |       618 |       623 |       628 |       643 |       666 |       736 |      1593 |
|                    Δ                     |     -7298 |     -7463 |     -7622 |     -7736 |     -7811 |     -8206 |     -8207 |      1471 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1471 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       127 |       124 |       121 |       120 |       118 |       113 |       112 |       122 |
|                  jbird                   |      1686 |      1622 |      1611 |      1597 |      1552 |      1503 |      1362 |      1593 |
|                    Δ                     |      1559 |      1498 |      1490 |      1477 |      1434 |      1390 |      1250 |      1471 |
|              Improvement %               |      1228 |      1208 |      1231 |      1231 |      1215 |      1230 |      1116 |      1471 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        61 |        86 |       111 |       127 |       136 |       136 |       122 |
|                  jbird                   |        35 |        36 |        36 |        36 |        36 |        36 |        36 |      1593 |
|                    Δ                     |         0 |       -25 |       -50 |       -75 |       -91 |      -100 |      -100 |      1471 |
|              Improvement %               |         0 |        41 |        58 |        68 |        72 |        74 |        74 |      1471 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       122 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1471 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       122 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1471 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       122 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |     -5684 |     -5685 |     -5685 |     -5685 |     -5685 |     -5685 |     -5685 |      1471 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1471 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       122 |
|                  jbird                   |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      1593 |
|                    Δ                     |       101 |       101 |       101 |       101 |       101 |       101 |       101 |      1471 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      1471 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       193 |       193 |       193 |       193 |       194 |       202 |       202 |       122 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1593 |
|                    Δ                     |      -179 |      -179 |      -179 |      -179 |      -180 |      -188 |      -187 |      1471 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      1471 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       122 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |       449 |       449 |       449 |       449 |       449 |       449 |       449 |      1471 |
|              Improvement %               |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1471 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       705 |       738 |       746 |       756 |       768 |       792 |       820 |      1329 |
|                  jbird                   |       132 |       143 |       147 |       150 |       156 |       175 |       254 |      6604 |
|                    Δ                     |      -573 |      -595 |      -599 |      -606 |      -612 |      -617 |      -566 |      5275 |
|              Improvement %               |        81 |        81 |        80 |        80 |        80 |        78 |        69 |      5275 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       706 |       740 |       748 |       757 |       768 |       794 |       817 |      1329 |
|                  jbird                   |       134 |       144 |       148 |       151 |       158 |       173 |       251 |      6604 |
|                    Δ                     |      -572 |      -596 |      -600 |      -606 |      -610 |      -621 |      -566 |      5275 |
|              Improvement %               |        81 |        81 |        80 |        80 |        79 |        78 |        69 |      5275 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1419 |      1355 |      1341 |      1323 |      1302 |      1263 |      1219 |      1329 |
|                  jbird                   |      7561 |      7015 |      6827 |      6683 |      6403 |      5731 |      3936 |      6604 |
|                    Δ                     |      6142 |      5660 |      5486 |      5360 |      5101 |      4468 |      2717 |      5275 |
|              Improvement %               |       433 |       418 |       409 |       405 |       392 |       354 |       223 |      5275 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |       122 |       213 |       310 |       364 |       398 |       403 |      1329 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      6604 |
|                    Δ                     |         0 |       -88 |      -179 |      -276 |      -330 |      -364 |      -369 |      5275 |
|              Improvement %               |         0 |        72 |        84 |        89 |        91 |        91 |        92 |      5275 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |      1329 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      5275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5275 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1443 |      1329 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1443 |      5275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5275 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1451 |      1451 |      1451 |      1451 |      1451 |      1451 |      1454 |      1329 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |      -543 |      -543 |      -543 |      -543 |      -543 |      -543 |      -546 |      5275 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        38 |      5275 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       315 |       315 |       315 |       315 |       315 |       315 |       319 |      1329 |
|                  jbird                   |       766 |       766 |       766 |       766 |       766 |       766 |       766 |      6604 |
|                    Δ                     |       451 |       451 |       451 |       451 |       451 |       451 |       447 |      5275 |
|              Improvement %               |      -143 |      -143 |      -143 |      -143 |      -143 |      -143 |      -140 |      5275 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     18268 |     18317 |     18334 |     18350 |     18399 |     18891 |     19012 |      1329 |
|                  jbird                   |      3429 |      3430 |      3430 |      3430 |      3430 |      3447 |      3472 |      6604 |
|                    Δ                     |    -14839 |    -14887 |    -14904 |    -14920 |    -14969 |    -15444 |    -15540 |      5275 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        82 |        82 |      5275 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1329 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |       897 |       897 |       897 |       897 |       897 |       897 |       897 |      5275 |
|              Improvement %               |     -8155 |     -8155 |     -8155 |     -8155 |     -8155 |     -8155 |     -8155 |      5275 |

<p>
</details>

