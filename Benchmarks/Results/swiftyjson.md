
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
|                swiftyjson                |      9122 |      9773 |     10330 |     10543 |     10912 |     13617 |     13617 |        98 |
|                  jbird                   |       904 |       932 |       945 |       958 |       976 |      1213 |      1444 |      1045 |
|                    Δ                     |     -8218 |     -8841 |     -9385 |     -9585 |     -9936 |    -12404 |    -12173 |       947 |
|              Improvement %               |        90 |        90 |        91 |        91 |        91 |        91 |        89 |       947 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9122 |      9765 |     10322 |     10543 |     10920 |     13633 |     13633 |        98 |
|                  jbird                   |       906 |       933 |       946 |       959 |       976 |      1215 |      1441 |      1045 |
|                    Δ                     |     -8216 |     -8832 |     -9376 |     -9584 |     -9944 |    -12418 |    -12192 |       947 |
|              Improvement %               |        90 |        90 |        91 |        91 |        91 |        91 |        89 |       947 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       110 |       102 |        97 |        95 |        92 |        73 |        73 |        98 |
|                  jbird                   |      1106 |      1074 |      1058 |      1043 |      1025 |       825 |       693 |      1045 |
|                    Δ                     |       996 |       972 |       961 |       948 |       933 |       752 |       620 |       947 |
|              Improvement %               |       905 |       953 |       991 |       998 |      1014 |      1030 |       849 |       947 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        78 |       118 |       163 |       189 |       203 |       203 |        98 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1045 |
|                    Δ                     |        -3 |       -45 |       -85 |      -130 |      -156 |      -170 |      -170 |       947 |
|              Improvement %               |         8 |        58 |        72 |        80 |        83 |        84 |        84 |       947 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |        98 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       947 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14800 |     14800 |        98 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |    -14800 |       947 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        98 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1045 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       947 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       947 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |        98 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1045 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       947 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       947 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       258 |       258 |       258 |       258 |       258 |       264 |       264 |        98 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1045 |
|                    Δ                     |      -232 |      -232 |      -232 |      -232 |      -232 |      -238 |      -238 |       947 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       947 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |        98 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1045 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       947 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       947 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9530 |      9904 |     10084 |     10199 |     10461 |     11249 |     11249 |        99 |
|                  jbird                   |       976 |      1018 |      1038 |      1059 |      1086 |      1147 |      1198 |       955 |
|                    Δ                     |     -8554 |     -8886 |     -9046 |     -9140 |     -9375 |    -10102 |    -10051 |       856 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       856 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9521 |      9888 |     10076 |     10207 |     10453 |     11237 |     11237 |        99 |
|                  jbird                   |       978 |      1020 |      1039 |      1061 |      1085 |      1140 |      1185 |       955 |
|                    Δ                     |     -8543 |     -8868 |     -9037 |     -9146 |     -9368 |    -10097 |    -10052 |       856 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       856 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       101 |        99 |        98 |        96 |        89 |        89 |        99 |
|                  jbird                   |      1025 |       982 |       964 |       945 |       921 |       873 |       835 |       955 |
|                    Δ                     |       920 |       881 |       865 |       847 |       825 |       784 |       746 |       856 |
|              Improvement %               |       876 |       872 |       874 |       864 |       859 |       881 |       838 |       856 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        78 |       120 |       164 |       189 |       205 |       205 |        99 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       955 |
|                    Δ                     |        -1 |       -45 |       -87 |      -131 |      -156 |      -172 |      -172 |       856 |
|              Improvement %               |         3 |        58 |        72 |        80 |        83 |        84 |        84 |       856 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |        99 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       856 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       856 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14800 |     14800 |        99 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |    -14800 |       856 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       856 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        99 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       856 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       856 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |        99 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       856 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       856 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       267 |       267 |       267 |       267 |       267 |       280 |       280 |        99 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       955 |
|                    Δ                     |      -240 |      -240 |      -240 |      -240 |      -240 |      -253 |      -252 |       856 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       856 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |        99 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       856 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       856 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2066 |      2200 |      2253 |      2316 |      2408 |      2597 |      2910 |       440 |
|                  jbird                   |       229 |       236 |       240 |       248 |       257 |       278 |       557 |      4049 |
|                    Δ                     |     -1837 |     -1964 |     -2013 |     -2068 |     -2151 |     -2319 |     -2353 |      3609 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        81 |      3609 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2067 |      2202 |      2251 |      2316 |      2413 |      2593 |      2904 |       440 |
|                  jbird                   |       231 |       238 |       242 |       249 |       258 |       275 |       431 |      4049 |
|                    Δ                     |     -1836 |     -1964 |     -2009 |     -2067 |     -2155 |     -2318 |     -2473 |      3609 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        85 |      3609 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       484 |       455 |       444 |       432 |       415 |       385 |       344 |       440 |
|                  jbird                   |      4368 |      4235 |      4167 |      4041 |      3899 |      3603 |      1797 |      4049 |
|                    Δ                     |      3884 |      3780 |      3723 |      3609 |      3484 |      3218 |      1453 |      3609 |
|              Improvement %               |       802 |       831 |       839 |       835 |       840 |       836 |       422 |      3609 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       129 |       175 |       206 |       222 |       225 |       440 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4049 |
|                    Δ                     |         0 |       -47 |       -98 |      -144 |      -175 |      -191 |      -194 |      3609 |
|              Improvement %               |         0 |        60 |        76 |        82 |        85 |        86 |        86 |      3609 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       440 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3609 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       440 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3609 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       440 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3609 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3609 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       440 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4049 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3609 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3609 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62220 |     62292 |     62325 |     62358 |     62390 |     65700 |     65714 |       440 |
|                  jbird                   |      6456 |      6459 |      6459 |      6463 |      6472 |      6517 |      6649 |      4049 |
|                    Δ                     |    -55764 |    -55833 |    -55866 |    -55895 |    -55918 |    -59183 |    -59065 |      3609 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3609 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       440 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3609 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3609 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2306 |      2402 |      2447 |      2486 |      2556 |      2750 |      2826 |       406 |
|                  jbird                   |       250 |       260 |       264 |       274 |       283 |       306 |       408 |      3682 |
|                    Δ                     |     -2056 |     -2142 |     -2183 |     -2212 |     -2273 |     -2444 |     -2418 |      3276 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        86 |      3276 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2307 |      2404 |      2445 |      2486 |      2560 |      2748 |      2821 |       406 |
|                  jbird                   |       252 |       261 |       266 |       276 |       284 |       303 |       332 |      3682 |
|                    Δ                     |     -2055 |     -2143 |     -2179 |     -2210 |     -2276 |     -2445 |     -2489 |      3276 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      3276 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       434 |       416 |       409 |       403 |       391 |       364 |       354 |       406 |
|                  jbird                   |      3998 |      3851 |      3785 |      3655 |      3533 |      3269 |      2452 |      3682 |
|                    Δ                     |      3564 |      3435 |      3376 |      3252 |      3142 |      2905 |      2098 |      3276 |
|              Improvement %               |       821 |       826 |       825 |       807 |       804 |       798 |       593 |      3276 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        76 |       121 |       165 |       192 |       207 |       210 |       406 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3682 |
|                    Δ                     |         0 |       -45 |       -90 |      -134 |      -161 |      -176 |      -179 |      3276 |
|              Improvement %               |         0 |        59 |        74 |        81 |        84 |        85 |        85 |      3276 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       406 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3276 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3276 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       406 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3276 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3276 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       406 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3276 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3276 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       406 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3682 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3276 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3276 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     66276 |     66355 |     66388 |     66421 |     66454 |     69775 |     69775 |       406 |
|                  jbird                   |      6769 |      6771 |      6775 |      6775 |      6787 |      6832 |      6952 |      3682 |
|                    Δ                     |    -59507 |    -59584 |    -59613 |    -59646 |    -59667 |    -62943 |    -62823 |      3276 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3276 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       406 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3276 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3276 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4168 |      4321 |      4403 |      4657 |      4911 |      5247 |      5615 |       222 |
|                  jbird                   |       459 |       482 |       498 |       508 |       520 |       667 |      1241 |      1985 |
|                    Δ                     |     -3709 |     -3839 |     -3905 |     -4149 |     -4391 |     -4580 |     -4374 |      1763 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        78 |      1763 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4168 |      4317 |      4403 |      4657 |      4915 |      5231 |      5618 |       222 |
|                  jbird                   |       460 |       484 |       499 |       509 |       520 |       613 |       792 |      1985 |
|                    Δ                     |     -3708 |     -3833 |     -3904 |     -4148 |     -4395 |     -4618 |     -4826 |      1763 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        86 |      1763 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       240 |       232 |       227 |       215 |       204 |       191 |       178 |       222 |
|                  jbird                   |      2180 |      2075 |      2010 |      1970 |      1924 |      1500 |       806 |      1985 |
|                    Δ                     |      1940 |      1843 |      1783 |      1755 |      1720 |      1309 |       628 |      1763 |
|              Improvement %               |       808 |       794 |       785 |       816 |       843 |       685 |       353 |      1763 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        80 |       128 |       177 |       207 |       223 |       226 |       222 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1985 |
|                    Δ                     |         0 |       -48 |       -96 |      -145 |      -175 |      -191 |      -194 |      1763 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |      1763 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1763 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1763 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1763 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1763 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       222 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1763 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1763 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       222 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1985 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1763 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1763 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       123 |       123 |       124 |       124 |       124 |       130 |       130 |       222 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      1985 |
|                    Δ                     |      -110 |      -110 |      -111 |      -111 |      -111 |      -117 |      -117 |      1763 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        90 |        90 |      1763 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       222 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1763 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1763 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4285 |      4420 |      4493 |      4583 |      4661 |      4878 |      4907 |       222 |
|                  jbird                   |       507 |       541 |       546 |       553 |       564 |       593 |       725 |      1814 |
|                    Δ                     |     -3778 |     -3879 |     -3947 |     -4030 |     -4097 |     -4285 |     -4182 |      1592 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        85 |      1592 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4291 |      4411 |      4489 |      4583 |      4665 |      4874 |      4906 |       222 |
|                  jbird                   |       509 |       542 |       548 |       554 |       563 |       586 |       717 |      1814 |
|                    Δ                     |     -3782 |     -3869 |     -3941 |     -4029 |     -4102 |     -4288 |     -4189 |      1592 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        85 |      1592 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       233 |       226 |       223 |       218 |       215 |       205 |       204 |       222 |
|                  jbird                   |      1972 |      1851 |      1833 |      1810 |      1775 |      1686 |      1380 |      1814 |
|                    Δ                     |      1739 |      1625 |      1610 |      1592 |      1560 |      1481 |      1176 |      1592 |
|              Improvement %               |       746 |       719 |       722 |       730 |       726 |       722 |       576 |      1592 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        80 |       129 |       177 |       206 |       225 |       225 |       222 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1814 |
|                    Δ                     |         0 |       -48 |       -97 |      -145 |      -174 |      -193 |      -193 |      1592 |
|              Improvement %               |         0 |        60 |        75 |        82 |        84 |        86 |        86 |      1592 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1592 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1592 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1592 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1592 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       222 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1592 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1592 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       222 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1814 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1592 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1592 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       125 |       125 |       125 |       125 |       132 |       132 |       222 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1814 |
|                    Δ                     |      -112 |      -111 |      -111 |      -111 |      -111 |      -118 |      -118 |      1592 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |      1592 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       222 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1592 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1592 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44786 |     45023 |     45187 |     45482 |     45908 |     46250 |     46250 |        23 |
|                  jbird                   |      4766 |      4948 |      5001 |      5063 |      5124 |      5779 |      6194 |       199 |
|                    Δ                     |    -40020 |    -40075 |    -40186 |    -40419 |    -40784 |    -40471 |    -40056 |       176 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        87 |       176 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44743 |     44990 |     45154 |     45449 |     45875 |     46215 |     46215 |        23 |
|                  jbird                   |      4768 |      4944 |      4997 |      5063 |      5116 |      5788 |      6188 |       199 |
|                    Δ                     |    -39975 |    -40046 |    -40157 |    -40386 |    -40759 |    -40427 |    -40027 |       176 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        87 |       176 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       210 |       202 |       200 |       198 |       195 |       173 |       161 |       199 |
|                    Δ                     |       188 |       180 |       178 |       176 |       173 |       151 |       139 |       176 |
|              Improvement %               |       855 |       818 |       809 |       800 |       786 |       686 |       632 |       176 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       199 |
|                    Δ                     |       -13 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       176 |
|              Improvement %               |        23 |        55 |        71 |        78 |        81 |        82 |        82 |       176 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       199 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       176 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       176 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       199 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       176 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       176 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1250 |      1251 |      1251 |      1252 |      1252 |      1253 |      1253 |        23 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       132 |       199 |
|                    Δ                     |     -1121 |     -1122 |     -1122 |     -1123 |     -1123 |     -1123 |     -1121 |       176 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |       176 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       199 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       176 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       176 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44358 |     44925 |     45154 |     45646 |     45777 |     45921 |     45921 |        23 |
|                  jbird                   |      5170 |      5427 |      5472 |      5497 |      5538 |      5685 |      5735 |       183 |
|                    Δ                     |    -39188 |    -39498 |    -39682 |    -40149 |    -40239 |    -40236 |    -40186 |       160 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |       160 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44317 |     44892 |     45122 |     45613 |     45711 |     45871 |     45871 |        23 |
|                  jbird                   |      5176 |      5427 |      5472 |      5493 |      5538 |      5652 |      5660 |       183 |
|                    Δ                     |    -39141 |    -39465 |    -39650 |    -40120 |    -40173 |    -40219 |    -40211 |       160 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |       160 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        22 |        22 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       193 |       184 |       183 |       182 |       181 |       176 |       174 |       183 |
|                    Δ                     |       170 |       162 |       161 |       160 |       159 |       154 |       152 |       160 |
|              Improvement %               |       739 |       736 |       732 |       727 |       723 |       700 |       691 |       160 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       183 |
|                    Δ                     |       -13 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       160 |
|              Improvement %               |        23 |        55 |        71 |        78 |        81 |        82 |        82 |       160 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       160 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       160 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       183 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       160 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       160 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       183 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       160 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       160 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1244 |      1246 |      1246 |      1246 |      1247 |      1247 |      1247 |        23 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       183 |
|                    Δ                     |     -1109 |     -1111 |     -1111 |     -1111 |     -1112 |     -1111 |     -1111 |       160 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       160 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       183 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       160 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       160 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       553 |       580 |       598 |       620 |       636 |       663 |       809 |      1654 |
|                  jbird                   |        59 |        64 |        65 |        66 |        67 |        80 |       137 |     14535 |
|                    Δ                     |      -494 |      -516 |      -533 |      -554 |      -569 |      -583 |      -672 |     12881 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        83 |     12881 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       555 |       582 |       599 |       621 |       637 |       663 |       810 |      1654 |
|                  jbird                   |        61 |        66 |        67 |        67 |        69 |        80 |       134 |     14535 |
|                    Δ                     |      -494 |      -516 |      -532 |      -554 |      -568 |      -583 |      -676 |     12881 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        83 |     12881 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1808 |      1725 |      1673 |      1614 |      1573 |      1509 |      1237 |      1654 |
|                  jbird                   |     16830 |     15639 |     15439 |     15231 |     14895 |     12567 |      7306 |     14535 |
|                    Δ                     |     15022 |     13914 |     13766 |     13617 |     13322 |     11058 |      6069 |     12881 |
|              Improvement %               |       831 |       807 |       823 |       844 |       847 |       733 |       491 |     12881 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        77 |       127 |       174 |       204 |       221 |       223 |      1654 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14535 |
|                    Δ                     |         0 |       -46 |       -96 |      -143 |      -173 |      -190 |      -192 |     12881 |
|              Improvement %               |         0 |        60 |        76 |        82 |        85 |        86 |        86 |     12881 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1654 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12881 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12881 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1654 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12881 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12881 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1654 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12881 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12881 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1654 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14535 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12881 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12881 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16185 |     16228 |     16237 |     16253 |     16278 |     17072 |     17143 |      1654 |
|                  jbird                   |      1633 |      1634 |      1636 |      1637 |      1638 |      1655 |      1771 |     14535 |
|                    Δ                     |    -14552 |    -14594 |    -14601 |    -14616 |    -14640 |    -15417 |    -15372 |     12881 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     12881 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1654 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12881 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12881 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       556 |       583 |       598 |       613 |       624 |       662 |       802 |      1658 |
|                  jbird                   |        65 |        70 |        70 |        71 |        73 |        86 |       153 |     13397 |
|                    Δ                     |      -491 |      -513 |      -528 |      -542 |      -551 |      -576 |      -649 |     11739 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        81 |     11739 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       558 |       585 |       600 |       613 |       624 |       659 |       793 |      1658 |
|                  jbird                   |        66 |        71 |        72 |        73 |        75 |        86 |       154 |     13397 |
|                    Δ                     |      -492 |      -514 |      -528 |      -540 |      -549 |      -573 |      -639 |     11739 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        81 |     11739 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1797 |      1716 |      1672 |      1632 |      1604 |      1511 |      1246 |      1658 |
|                  jbird                   |     15414 |     14383 |     14207 |     14023 |     13671 |     11575 |      6554 |     13397 |
|                    Δ                     |     13617 |     12667 |     12535 |     12391 |     12067 |     10064 |      5308 |     11739 |
|              Improvement %               |       758 |       738 |       750 |       759 |       752 |       666 |       426 |     11739 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        78 |       125 |       174 |       203 |       222 |       222 |      1658 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13397 |
|                    Δ                     |         0 |       -47 |       -94 |      -143 |      -172 |      -191 |      -191 |     11739 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |     11739 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1658 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     11739 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11739 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1658 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     11739 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11739 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1658 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     11739 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     11739 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1658 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13397 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     11739 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     11739 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16224 |     16261 |     16278 |     16286 |     16310 |     17121 |     17164 |      1658 |
|                  jbird                   |      1711 |      1712 |      1714 |      1715 |      1717 |      1735 |      1770 |     13397 |
|                    Δ                     |    -14513 |    -14549 |    -14564 |    -14571 |    -14593 |    -15386 |    -15394 |     11739 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     11739 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1658 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     11739 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     11739 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2626 |      2757 |      2826 |      2888 |      2920 |      3035 |      3201 |       354 |
|                  jbird                   |        63 |        71 |        74 |        76 |        78 |        89 |       142 |     12914 |
|                    Δ                     |     -2563 |     -2686 |     -2752 |     -2812 |     -2842 |     -2946 |     -3059 |     12560 |
|              Improvement %               |        98 |        97 |        97 |        97 |        97 |        97 |        96 |     12560 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2628 |      2759 |      2820 |      2884 |      2918 |      3029 |      3194 |       354 |
|                  jbird                   |        64 |        73 |        76 |        77 |        80 |        89 |       125 |     12914 |
|                    Δ                     |     -2564 |     -2686 |     -2744 |     -2807 |     -2838 |     -2940 |     -3069 |     12560 |
|              Improvement %               |        98 |        97 |        97 |        97 |        97 |        97 |        96 |     12560 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       381 |       363 |       354 |       347 |       343 |       330 |       312 |       354 |
|                  jbird                   |     15936 |     14015 |     13519 |     13223 |     12807 |     11271 |      7067 |     12914 |
|                    Δ                     |     15555 |     13652 |     13165 |     12876 |     12464 |     10941 |      6755 |     12560 |
|              Improvement %               |      4083 |      3761 |      3719 |      3711 |      3634 |      3315 |      2165 |     12560 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        38 |        46 |        53 |        57 |        60 |        60 |       354 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12914 |
|                    Δ                     |         0 |        -7 |       -15 |       -22 |       -26 |       -29 |       -29 |     12560 |
|              Improvement %               |         0 |        18 |        33 |        42 |        46 |        48 |        48 |     12560 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       354 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     12560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12560 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       354 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     12560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12560 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       354 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     12560 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     12560 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       354 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12914 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     12560 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     12560 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     83057 |     83100 |     83165 |     83165 |     83165 |     88015 |     88245 |       354 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1972 |      2204 |     12914 |
|                    Δ                     |    -81103 |    -81145 |    -81210 |    -81210 |    -81210 |    -86043 |    -86041 |     12560 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     12560 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       354 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     12560 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12560 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57301 |     57541 |     57901 |     58098 |     59179 |     59189 |     59189 |        18 |
|                  jbird                   |      3510 |      3615 |      3662 |      3736 |      3789 |      3871 |      4162 |       272 |
|                    Δ                     |    -53791 |    -53926 |    -54239 |    -54362 |    -55390 |    -55318 |    -55027 |       254 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       254 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57287 |     57508 |     57868 |     58065 |     59146 |     59151 |     59151 |        18 |
|                  jbird                   |      3500 |      3611 |      3660 |      3736 |      3779 |      3860 |      4150 |       272 |
|                    Δ                     |    -53787 |    -53897 |    -54208 |    -54329 |    -55367 |    -55291 |    -55001 |       254 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       254 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |        18 |
|                  jbird                   |       285 |       277 |       273 |       268 |       264 |       258 |       240 |       272 |
|                    Δ                     |       268 |       260 |       256 |       251 |       247 |       241 |       223 |       254 |
|              Improvement %               |      1576 |      1529 |      1506 |      1476 |      1453 |      1418 |      1312 |       254 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        91 |       125 |       168 |       194 |       202 |       202 |        18 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       272 |
|                    Δ                     |       -20 |       -53 |       -87 |      -130 |      -156 |      -164 |      -164 |       254 |
|              Improvement %               |        36 |        58 |        70 |        77 |        80 |        81 |        81 |       254 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       254 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       254 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       272 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       254 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       254 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        18 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       272 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       254 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       254 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1727 |      1727 |      1727 |      1727 |      1727 |      1727 |      1727 |        18 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       118 |       272 |
|                    Δ                     |     -1610 |     -1610 |     -1610 |     -1610 |     -1610 |     -1610 |     -1609 |       254 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       254 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       272 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       254 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       254 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       136 |       143 |       151 |       159 |       164 |       182 |       334 |      6408 |
|                  jbird                   |        21 |        22 |        22 |        22 |        23 |        32 |       157 |     38518 |
|                    Δ                     |      -115 |      -121 |      -129 |      -137 |      -141 |      -150 |      -177 |     32110 |
|              Improvement %               |        85 |        85 |        85 |        86 |        86 |        82 |        53 |     32110 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       138 |       144 |       153 |       161 |       166 |       182 |       336 |      6408 |
|                  jbird                   |        22 |        24 |        24 |        24 |        24 |        34 |       140 |     38518 |
|                    Δ                     |      -116 |      -120 |      -129 |      -137 |      -142 |      -148 |      -196 |     32110 |
|              Improvement %               |        84 |        83 |        84 |        85 |        86 |        81 |        58 |     32110 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7333 |      7015 |      6627 |      6275 |      6087 |      5483 |      2994 |      6408 |
|                  jbird                   |     48291 |     45567 |     45215 |     44863 |     44287 |     31023 |      6371 |     38518 |
|                    Δ                     |     40958 |     38552 |     38588 |     38588 |     38200 |     25540 |      3377 |     32110 |
|              Improvement %               |       559 |       550 |       582 |       615 |       628 |       466 |       113 |     32110 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        42 |        54 |        66 |        73 |        77 |        78 |      6408 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     38518 |
|                    Δ                     |         0 |       -11 |       -23 |       -35 |       -42 |       -46 |       -47 |     32110 |
|              Improvement %               |         0 |        26 |        43 |        53 |        58 |        60 |        60 |     32110 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6408 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     32110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32110 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6408 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     32110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32110 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6408 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     32110 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     32110 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6408 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     38518 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     32110 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     32110 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3064 |      3066 |      3072 |      3074 |      3076 |      3193 |      3236 |      6408 |
|                  jbird                   |       557 |       558 |       558 |       558 |       558 |       568 |       606 |     38518 |
|                    Δ                     |     -2507 |     -2508 |     -2514 |     -2516 |     -2518 |     -2625 |     -2630 |     32110 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        81 |     32110 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6408 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     32110 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     32110 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1558 |      1627 |      1656 |      1686 |      1721 |      1848 |      1960 |       600 |
|                  jbird                   |        51 |        56 |        58 |        60 |        63 |        73 |       510 |     16236 |
|                    Δ                     |     -1507 |     -1571 |     -1598 |     -1626 |     -1658 |     -1775 |     -1450 |     15636 |
|              Improvement %               |        97 |        97 |        96 |        96 |        96 |        96 |        74 |     15636 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1560 |      1627 |      1658 |      1687 |      1718 |      1847 |      1961 |       600 |
|                  jbird                   |        52 |        57 |        59 |        61 |        64 |        72 |       237 |     16236 |
|                    Δ                     |     -1508 |     -1570 |     -1599 |     -1626 |     -1654 |     -1775 |     -1724 |     15636 |
|              Improvement %               |        97 |        96 |        96 |        96 |        96 |        96 |        88 |     15636 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       642 |       615 |       604 |       594 |       581 |       541 |       510 |       600 |
|                  jbird                   |     19721 |     17951 |     17375 |     16799 |     15959 |     13679 |      1960 |     16236 |
|                    Δ                     |     19079 |     17336 |     16771 |     16205 |     15378 |     13138 |      1450 |     15636 |
|              Improvement %               |      2972 |      2819 |      2777 |      2728 |      2647 |      2428 |       284 |     15636 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        44 |        57 |        70 |        78 |        83 |        83 |       600 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16236 |
|                    Δ                     |         0 |       -13 |       -26 |       -39 |       -47 |       -52 |       -52 |     15636 |
|              Improvement %               |         0 |        30 |        46 |        56 |        60 |        63 |        63 |     15636 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       600 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     15636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15636 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       600 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     15636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15636 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       600 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     15636 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     15636 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       600 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16236 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     15636 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     15636 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     49893 |     49938 |     49938 |     49938 |     49971 |     52855 |     53039 |       600 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1798 |     16236 |
|                    Δ                     |    -48331 |    -48375 |    -48375 |    -48375 |    -48408 |    -51277 |    -51241 |     15636 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     15636 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       600 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     15636 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     15636 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1013 |      1072 |      1089 |      1111 |      1134 |      1225 |      1421 |       911 |
|                  jbird                   |        33 |        35 |        36 |        37 |        40 |        54 |       886 |     24521 |
|                    Δ                     |      -980 |     -1037 |     -1053 |     -1074 |     -1094 |     -1171 |      -535 |     23610 |
|              Improvement %               |        97 |        97 |        97 |        97 |        96 |        96 |        38 |     23610 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1014 |      1072 |      1091 |      1110 |      1134 |      1227 |      1424 |       911 |
|                  jbird                   |        34 |        37 |        38 |        39 |        42 |        54 |       141 |     24521 |
|                    Δ                     |      -980 |     -1035 |     -1053 |     -1071 |     -1092 |     -1173 |     -1283 |     23610 |
|              Improvement %               |        97 |        97 |        97 |        96 |        96 |        96 |        90 |     23610 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       987 |       934 |       919 |       900 |       882 |       817 |       704 |       911 |
|                  jbird                   |     30730 |     28207 |     27759 |     26911 |     24959 |     18447 |      1129 |     24521 |
|                    Δ                     |     29743 |     27273 |     26840 |     26011 |     24077 |     17630 |       425 |     23610 |
|              Improvement %               |      3013 |      2920 |      2921 |      2890 |      2730 |      2158 |        60 |     23610 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        59 |        88 |       117 |       135 |       145 |       146 |       911 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24521 |
|                    Δ                     |         0 |       -28 |       -57 |       -86 |      -104 |      -114 |      -115 |     23610 |
|              Improvement %               |         0 |        47 |        65 |        74 |        77 |        79 |        79 |     23610 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       911 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23610 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       911 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     23610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23610 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       911 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     23610 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23610 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       911 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24521 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     23610 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     23610 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     30197 |     30228 |     30228 |     30245 |     30278 |     31982 |     32220 |       911 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       959 |      1070 |     24521 |
|                    Δ                     |    -29250 |    -29281 |    -29280 |    -29297 |    -29330 |    -31023 |    -31150 |     23610 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     23610 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       911 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     23610 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23610 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     90000 |     94015 |     96127 |     99455 |    104255 |    124799 |    179291 |      9865 |
|                  jbird                   |      7708 |      8295 |      8335 |      8423 |      8543 |     12167 |    109042 |     84022 |
|                    Δ                     |    -82292 |    -85720 |    -87792 |    -91032 |    -95712 |   -112632 |    -70249 |     74157 |
|              Improvement %               |        91 |        91 |        91 |        92 |        92 |        90 |        39 |     74157 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        92 |        96 |        98 |       101 |       106 |       122 |       207 |      9865 |
|                  jbird                   |         9 |        10 |        10 |        10 |        10 |        15 |        79 |     84022 |
|                    Δ                     |       -83 |       -86 |       -88 |       -91 |       -96 |      -107 |      -128 |     74157 |
|              Improvement %               |        90 |        90 |        90 |        90 |        91 |        88 |        62 |     74157 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        10 |        10 |        10 |         8 |         6 |      9865 |
|                  jbird                   |       130 |       121 |       120 |       119 |       117 |        82 |         9 |     84022 |
|                    Δ                     |       119 |       110 |       110 |       109 |       107 |        74 |         3 |     74157 |
|              Improvement %               |      1082 |      1000 |      1100 |      1090 |      1070 |       925 |        50 |     74157 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       189 |       343 |       509 |       601 |       657 |       665 |      9865 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84022 |
|                    Δ                     |         0 |      -158 |      -312 |      -478 |      -570 |      -626 |      -634 |     74157 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |     74157 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9865 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     74157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74157 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9865 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     74157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74157 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9865 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     74157 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     74157 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9865 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84022 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     74157 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     74157 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2545 |      2562 |      2570 |      2580 |      2593 |      2716 |      2784 |      9865 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       258 |     84022 |
|                    Δ                     |     -2340 |     -2357 |     -2365 |     -2375 |     -2388 |     -2506 |     -2526 |     74157 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     74157 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9865 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     74157 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     74157 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7688 |      7864 |      7922 |      8040 |      8139 |      8905 |      9528 |       126 |
|                  jbird                   |       633 |       682 |       696 |       718 |       835 |      1364 |      2357 |      1345 |
|                    Δ                     |     -7055 |     -7182 |     -7226 |     -7322 |     -7304 |     -7541 |     -7171 |      1219 |
|              Improvement %               |        92 |        91 |        91 |        91 |        90 |        85 |        75 |      1219 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7693 |      7860 |      7913 |      8024 |      8139 |      8913 |      9524 |       126 |
|                  jbird                   |       634 |       684 |       698 |       718 |       803 |      1177 |      1317 |      1345 |
|                    Δ                     |     -7059 |     -7176 |     -7215 |     -7306 |     -7336 |     -7736 |     -8207 |      1219 |
|              Improvement %               |        92 |        91 |        91 |        91 |        90 |        87 |        86 |      1219 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       130 |       127 |       126 |       124 |       123 |       112 |       105 |       126 |
|                  jbird                   |      1580 |      1466 |      1437 |      1393 |      1199 |       734 |       424 |      1345 |
|                    Δ                     |      1450 |      1339 |      1311 |      1269 |      1076 |       622 |       319 |      1219 |
|              Improvement %               |      1115 |      1054 |      1040 |      1023 |       875 |       555 |       304 |      1219 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        60 |        85 |       111 |       127 |       136 |       138 |       126 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1345 |
|                    Δ                     |        -1 |       -28 |       -53 |       -79 |       -95 |      -104 |      -106 |      1219 |
|              Improvement %               |         3 |        47 |        62 |        71 |        75 |        76 |        77 |      1219 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       126 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1219 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1219 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       126 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1219 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1219 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       126 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1219 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1219 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       126 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1345 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1219 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1219 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       194 |       194 |       194 |       194 |       195 |       201 |       204 |       126 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1345 |
|                    Δ                     |      -178 |      -178 |      -178 |      -178 |      -179 |      -184 |      -187 |      1219 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1219 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       126 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1219 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1219 |

<p>
</details>

