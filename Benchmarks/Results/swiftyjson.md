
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
|                swiftyjson                |      8406 |      8528 |      8602 |      8700 |      8872 |      9765 |     10420 |       116 |
|                  jbird                   |       901 |       952 |       975 |       992 |      1013 |      1117 |      1296 |      1019 |
|                    Δ                     |     -7505 |     -7576 |     -7627 |     -7708 |     -7859 |     -8648 |     -9124 |       903 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       903 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8413 |      8520 |      8593 |      8692 |      8880 |      9773 |     10417 |       116 |
|                  jbird                   |       902 |       954 |       976 |       993 |      1012 |      1104 |      1292 |      1019 |
|                    Δ                     |     -7511 |     -7566 |     -7617 |     -7699 |     -7868 |     -8669 |     -9125 |       903 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |       903 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       119 |       117 |       116 |       115 |       113 |       102 |        96 |       116 |
|                  jbird                   |      1110 |      1050 |      1026 |      1008 |       988 |       895 |       772 |      1019 |
|                    Δ                     |       991 |       933 |       910 |       893 |       875 |       793 |       676 |       903 |
|              Improvement %               |       833 |       797 |       784 |       777 |       774 |       777 |       704 |       903 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        83 |       133 |       185 |       217 |       234 |       234 |       116 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1019 |
|                    Δ                     |        -1 |       -50 |      -100 |      -152 |      -184 |      -201 |      -201 |       903 |
|              Improvement %               |         3 |        60 |        75 |        82 |        85 |        86 |        86 |       903 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       116 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       903 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       903 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       116 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       903 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       903 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       116 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1019 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       903 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       903 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       116 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1019 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       903 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       903 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       245 |       245 |       245 |       245 |       245 |       250 |       255 |       116 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1019 |
|                    Δ                     |      -219 |      -219 |      -219 |      -219 |      -219 |      -224 |      -229 |       903 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |       903 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       116 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1019 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       903 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       903 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9267 |      9601 |      9658 |      9724 |      9847 |     10510 |     11124 |       104 |
|                  jbird                   |       993 |      1054 |      1074 |      1091 |      1106 |      1141 |      1191 |       929 |
|                    Δ                     |     -8274 |     -8547 |     -8584 |     -8633 |     -8741 |     -9369 |     -9933 |       825 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       825 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9258 |      9593 |      9658 |      9724 |      9830 |     10502 |     11128 |       104 |
|                  jbird                   |       995 |      1055 |      1076 |      1092 |      1106 |      1137 |      1171 |       929 |
|                    Δ                     |     -8263 |     -8538 |     -8582 |     -8632 |     -8724 |     -9365 |     -9957 |       825 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       825 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       108 |       104 |       104 |       103 |       102 |        95 |        90 |       104 |
|                  jbird                   |      1007 |       949 |       931 |       917 |       904 |       877 |       839 |       929 |
|                    Δ                     |       899 |       845 |       827 |       814 |       802 |       782 |       749 |       825 |
|              Improvement %               |       832 |       812 |       795 |       790 |       786 |       823 |       832 |       825 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        79 |       123 |       170 |       198 |       213 |       213 |       104 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       929 |
|                    Δ                     |        -1 |       -46 |       -90 |      -137 |      -165 |      -180 |      -180 |       825 |
|              Improvement %               |         3 |        58 |        73 |        81 |        83 |        85 |        85 |       825 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       104 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       825 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       825 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       104 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       825 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       825 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       104 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       929 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       825 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       825 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       104 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       929 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       825 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       825 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       260 |       260 |       260 |       260 |       260 |       266 |       274 |       104 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       929 |
|                    Δ                     |      -233 |      -233 |      -233 |      -233 |      -233 |      -239 |      -246 |       825 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       825 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       104 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       929 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       825 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       825 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2149 |      2288 |      2322 |      2351 |      2380 |      2552 |      2764 |       430 |
|                  jbird                   |       229 |       243 |       251 |       256 |       264 |       283 |       343 |      3929 |
|                    Δ                     |     -1920 |     -2045 |     -2071 |     -2095 |     -2116 |     -2269 |     -2421 |      3499 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      3499 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2152 |      2284 |      2322 |      2351 |      2380 |      2537 |      2767 |       430 |
|                  jbird                   |       231 |       245 |       253 |       258 |       265 |       282 |       322 |      3929 |
|                    Δ                     |     -1921 |     -2039 |     -2069 |     -2093 |     -2115 |     -2255 |     -2445 |      3499 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      3499 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       465 |       437 |       431 |       425 |       420 |       392 |       362 |       430 |
|                  jbird                   |      4364 |      4111 |      3989 |      3903 |      3789 |      3531 |      2912 |      3929 |
|                    Δ                     |      3899 |      3674 |      3558 |      3478 |      3369 |      3139 |      2550 |      3499 |
|              Improvement %               |       838 |       841 |       826 |       818 |       802 |       801 |       704 |      3499 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       125 |       174 |       200 |       219 |       221 |       430 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3929 |
|                    Δ                     |         0 |       -47 |       -94 |      -143 |      -169 |      -188 |      -190 |      3499 |
|              Improvement %               |         0 |        60 |        75 |        82 |        84 |        86 |        86 |      3499 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       430 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3499 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3499 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       430 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3499 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3499 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       430 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3499 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3499 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       430 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3929 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3499 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3499 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62605 |     62685 |     62685 |     62718 |     62751 |     66060 |     66105 |       430 |
|                  jbird                   |      6463 |      6463 |      6468 |      6468 |      6480 |      6525 |      6642 |      3929 |
|                    Δ                     |    -56142 |    -56222 |    -56217 |    -56250 |    -56271 |    -59535 |    -59463 |      3499 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3499 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       430 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3499 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3499 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2125 |      2265 |      2320 |      2349 |      2380 |      2462 |      2565 |       432 |
|                  jbird                   |       250 |       266 |       275 |       281 |       289 |       306 |       450 |      3588 |
|                    Δ                     |     -1875 |     -1999 |     -2045 |     -2068 |     -2091 |     -2156 |     -2115 |      3156 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        82 |      3156 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2127 |      2265 |      2318 |      2349 |      2380 |      2468 |      2559 |       432 |
|                  jbird                   |       252 |       268 |       277 |       283 |       290 |       306 |       452 |      3588 |
|                    Δ                     |     -1875 |     -1997 |     -2041 |     -2066 |     -2090 |     -2162 |     -2107 |      3156 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        82 |      3156 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       471 |       442 |       431 |       426 |       420 |       406 |       390 |       432 |
|                  jbird                   |      4003 |      3759 |      3639 |      3561 |      3463 |      3267 |      2221 |      3588 |
|                    Δ                     |      3532 |      3317 |      3208 |      3135 |      3043 |      2861 |      1831 |      3156 |
|              Improvement %               |       750 |       750 |       744 |       736 |       725 |       705 |       469 |      3156 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        77 |       126 |       173 |       203 |       219 |       222 |       432 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3588 |
|                    Δ                     |         0 |       -46 |       -95 |      -142 |      -172 |      -188 |      -191 |      3156 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |      3156 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       432 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3156 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       432 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3156 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       432 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3156 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3156 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       432 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3588 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3156 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3156 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62539 |     62620 |     62652 |     62652 |     62685 |     65995 |     66056 |       432 |
|                  jbird                   |      6775 |      6779 |      6779 |      6783 |      6795 |      6840 |      6947 |      3588 |
|                    Δ                     |    -55764 |    -55841 |    -55873 |    -55869 |    -55890 |    -59155 |    -59109 |      3156 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      3156 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       432 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3156 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3156 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4691 |      4837 |      4903 |      4985 |      5042 |      5136 |      5349 |       204 |
|                  jbird                   |       447 |       481 |       491 |       503 |       517 |       540 |       707 |      2012 |
|                    Δ                     |     -4244 |     -4356 |     -4412 |     -4482 |     -4525 |     -4596 |     -4642 |      1808 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        87 |      1808 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4690 |      4837 |      4899 |      4985 |      5034 |      5116 |      5349 |       204 |
|                  jbird                   |       449 |       483 |       493 |       504 |       517 |       541 |       689 |      2012 |
|                    Δ                     |     -4241 |     -4354 |     -4406 |     -4481 |     -4517 |     -4575 |     -4660 |      1808 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        87 |      1808 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       213 |       207 |       204 |       201 |       198 |       195 |       187 |       204 |
|                  jbird                   |      2235 |      2079 |      2036 |      1988 |      1937 |      1852 |      1414 |      2012 |
|                    Δ                     |      2022 |      1872 |      1832 |      1787 |      1739 |      1657 |      1227 |      1808 |
|              Improvement %               |       949 |       904 |       898 |       889 |       878 |       850 |       656 |      1808 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        77 |       120 |       166 |       193 |       208 |       210 |       204 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2012 |
|                    Δ                     |         0 |       -45 |       -88 |      -134 |      -161 |      -176 |      -178 |      1808 |
|              Improvement %               |         0 |        58 |        73 |        81 |        83 |        85 |        85 |      1808 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       204 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1808 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1808 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       204 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1808 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1808 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       204 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1808 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1808 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       204 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2012 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1808 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1808 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       132 |       132 |       132 |       132 |       132 |       137 |       139 |       204 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2012 |
|                    Δ                     |      -119 |      -119 |      -119 |      -119 |      -119 |      -124 |      -126 |      1808 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        91 |        91 |      1808 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       204 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1808 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1808 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4544 |      4682 |      4755 |      4813 |      4854 |      5255 |      5453 |       210 |
|                  jbird                   |       491 |       521 |       533 |       545 |       557 |       584 |       666 |      1860 |
|                    Δ                     |     -4053 |     -4161 |     -4222 |     -4268 |     -4297 |     -4671 |     -4787 |      1650 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      1650 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4537 |      4682 |      4747 |      4813 |      4854 |      5259 |      5455 |       210 |
|                  jbird                   |       493 |       523 |       535 |       546 |       557 |       584 |       668 |      1860 |
|                    Δ                     |     -4044 |     -4159 |     -4212 |     -4267 |     -4297 |     -4675 |     -4787 |      1650 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |      1650 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       220 |       214 |       210 |       208 |       206 |       190 |       183 |       210 |
|                  jbird                   |      2035 |      1920 |      1877 |      1836 |      1795 |      1713 |      1502 |      1860 |
|                    Δ                     |      1815 |      1706 |      1667 |      1628 |      1589 |      1523 |      1319 |      1650 |
|              Improvement %               |       825 |       797 |       794 |       783 |       771 |       802 |       721 |      1650 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        77 |       123 |       171 |       198 |       213 |       215 |       210 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1860 |
|                    Δ                     |         0 |       -45 |       -91 |      -139 |      -166 |      -181 |      -183 |      1650 |
|              Improvement %               |         0 |        58 |        74 |        81 |        84 |        85 |        85 |      1650 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       210 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1650 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1650 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       210 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1650 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1650 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       210 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1650 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1650 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       210 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1860 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1650 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1650 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       128 |       128 |       128 |       128 |       128 |       135 |       135 |       210 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1860 |
|                    Δ                     |      -114 |      -114 |      -114 |      -114 |      -114 |      -121 |      -121 |      1650 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      1650 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       210 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1650 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1650 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45286 |     45711 |     46006 |     46399 |     46662 |     47054 |     47054 |        22 |
|                  jbird                   |      4664 |      4796 |      4858 |      4919 |      4956 |      5054 |      5125 |       206 |
|                    Δ                     |    -40622 |    -40915 |    -41148 |    -41480 |    -41706 |    -42000 |    -41929 |       184 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        89 |       184 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45259 |     45679 |     45974 |     46399 |     46596 |     47007 |     47007 |        22 |
|                  jbird                   |      4661 |      4796 |      4854 |      4911 |      4956 |      5050 |      5086 |       206 |
|                    Δ                     |    -40598 |    -40883 |    -41120 |    -41488 |    -41640 |    -41957 |    -41921 |       184 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        89 |       184 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        21 |        21 |        21 |        22 |
|                  jbird                   |       214 |       209 |       206 |       203 |       202 |       198 |       195 |       206 |
|                    Δ                     |       192 |       187 |       184 |       181 |       181 |       177 |       174 |       184 |
|              Improvement %               |       873 |       850 |       836 |       823 |       862 |       843 |       829 |       184 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       144 |       196 |       222 |       239 |       239 |        22 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |       -14 |       -56 |       -99 |      -151 |      -177 |      -194 |      -194 |       184 |
|              Improvement %               |        25 |        55 |        69 |        77 |        80 |        81 |        81 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       184 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       184 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       206 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       184 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       184 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1244 |      1245 |      1246 |      1246 |      1246 |      1246 |      1246 |        22 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       206 |
|                    Δ                     |     -1115 |     -1116 |     -1117 |     -1117 |     -1117 |     -1116 |     -1116 |       184 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       184 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       184 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       184 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43622 |     44138 |     44270 |     44597 |     44728 |     44849 |     44849 |        23 |
|                  jbird                   |      5135 |      5415 |      5599 |      5865 |      6210 |      6717 |      6776 |       176 |
|                    Δ                     |    -38487 |    -38723 |    -38671 |    -38732 |    -38518 |    -38132 |    -38073 |       153 |
|              Improvement %               |        88 |        88 |        87 |        87 |        86 |        85 |        85 |       153 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     43594 |     44106 |     44237 |     44597 |     44696 |     44813 |     44813 |        23 |
|                  jbird                   |      5137 |      5407 |      5591 |      5857 |      6201 |      6726 |      6759 |       176 |
|                    Δ                     |    -38457 |    -38699 |    -38646 |    -38740 |    -38495 |    -38087 |    -38054 |       153 |
|              Improvement %               |        88 |        88 |        87 |        87 |        86 |        85 |        85 |       153 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       195 |       185 |       178 |       170 |       161 |       149 |       148 |       176 |
|                    Δ                     |       172 |       162 |       155 |       148 |       139 |       127 |       126 |       153 |
|              Improvement %               |       748 |       704 |       674 |       673 |       632 |       577 |       573 |       153 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       176 |
|                    Δ                     |       -14 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       153 |
|              Improvement %               |        25 |        55 |        71 |        78 |        81 |        82 |        82 |       153 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       153 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       153 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       176 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       153 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       153 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       176 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       153 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       153 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1230 |      1231 |      1231 |      1232 |      1232 |      1232 |      1232 |        23 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       176 |
|                    Δ                     |     -1095 |     -1096 |     -1096 |     -1097 |     -1097 |     -1096 |     -1096 |       153 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       153 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       176 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       153 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       153 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       553 |       584 |       601 |       613 |       626 |       662 |       741 |      1655 |
|                  jbird                   |        58 |        61 |        63 |        64 |        67 |        81 |       157 |     14950 |
|                    Δ                     |      -495 |      -523 |      -538 |      -549 |      -559 |      -581 |      -584 |     13295 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        88 |        79 |     13295 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       555 |       586 |       603 |       614 |       626 |       663 |       744 |      1655 |
|                  jbird                   |        60 |        62 |        65 |        66 |        69 |        79 |       134 |     14950 |
|                    Δ                     |      -495 |      -524 |      -538 |      -548 |      -557 |      -584 |      -610 |     13295 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        82 |     13295 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1809 |      1712 |      1665 |      1633 |      1599 |      1511 |      1349 |      1655 |
|                  jbird                   |     17217 |     16495 |     15895 |     15607 |     14911 |     12431 |      6376 |     14950 |
|                    Δ                     |     15408 |     14783 |     14230 |     13974 |     13312 |     10920 |      5027 |     13295 |
|              Improvement %               |       852 |       863 |       855 |       856 |       833 |       723 |       373 |     13295 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        77 |       127 |       175 |       204 |       220 |       223 |      1655 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14950 |
|                    Δ                     |         0 |       -46 |       -96 |      -144 |      -173 |      -189 |      -192 |     13295 |
|              Improvement %               |         0 |        60 |        76 |        82 |        85 |        86 |        86 |     13295 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1655 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13295 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13295 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1655 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13295 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13295 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1655 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13295 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13295 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1655 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14950 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13295 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13295 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16009 |     16048 |     16056 |     16073 |     16089 |     16908 |     16945 |      1655 |
|                  jbird                   |      1637 |      1638 |      1639 |      1639 |      1642 |      1658 |      1690 |     14950 |
|                    Δ                     |    -14372 |    -14410 |    -14417 |    -14434 |    -14447 |    -15250 |    -15255 |     13295 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     13295 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1655 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13295 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13295 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       532 |       565 |       580 |       590 |       605 |       638 |       686 |      1714 |
|                  jbird                   |        64 |        67 |        69 |        71 |        74 |        87 |       160 |     13613 |
|                    Δ                     |      -468 |      -498 |      -511 |      -519 |      -531 |      -551 |      -526 |     11899 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        86 |        77 |     11899 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       534 |       567 |       582 |       592 |       605 |       636 |       669 |      1714 |
|                  jbird                   |        65 |        69 |        71 |        72 |        76 |        87 |       162 |     13613 |
|                    Δ                     |      -469 |      -498 |      -511 |      -520 |      -529 |      -549 |      -507 |     11899 |
|              Improvement %               |        88 |        88 |        88 |        88 |        87 |        86 |        76 |     11899 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1880 |      1770 |      1725 |      1694 |      1655 |      1567 |      1457 |      1714 |
|                  jbird                   |     15727 |     14967 |     14423 |     14191 |     13503 |     11455 |      6250 |     13613 |
|                    Δ                     |     13847 |     13197 |     12698 |     12497 |     11848 |      9888 |      4793 |     11899 |
|              Improvement %               |       737 |       746 |       736 |       738 |       716 |       631 |       329 |     11899 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        81 |       130 |       179 |       210 |       228 |       230 |      1714 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13613 |
|                    Δ                     |         0 |       -50 |       -99 |      -148 |      -179 |      -197 |      -199 |     11899 |
|              Improvement %               |         0 |        62 |        76 |        83 |        85 |        86 |        87 |     11899 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1714 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     11899 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11899 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1714 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     11899 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11899 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1714 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     11899 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     11899 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1714 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13613 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     11899 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     11899 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15521 |     15557 |     15565 |     15581 |     15598 |     16409 |     16459 |      1714 |
|                  jbird                   |      1716 |      1716 |      1716 |      1717 |      1721 |      1738 |      1775 |     13613 |
|                    Δ                     |    -13805 |    -13841 |    -13849 |    -13864 |    -13877 |    -14671 |    -14684 |     11899 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     11899 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1714 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     11899 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     11899 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2549 |      2755 |      2822 |      2886 |      2918 |      3086 |      3128 |       355 |
|                  jbird                   |        60 |        65 |        69 |        72 |        76 |        88 |       173 |     13674 |
|                    Δ                     |     -2489 |     -2690 |     -2753 |     -2814 |     -2842 |     -2998 |     -2955 |     13319 |
|              Improvement %               |        98 |        98 |        98 |        98 |        97 |        97 |        94 |     13319 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2551 |      2750 |      2818 |      2888 |      2916 |      3088 |      3133 |       355 |
|                  jbird                   |        61 |        67 |        71 |        74 |        78 |        88 |       175 |     13674 |
|                    Δ                     |     -2490 |     -2683 |     -2747 |     -2814 |     -2838 |     -3000 |     -2958 |     13319 |
|              Improvement %               |        98 |        98 |        97 |        97 |        97 |        97 |        94 |     13319 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       392 |       363 |       354 |       347 |       343 |       324 |       320 |       355 |
|                  jbird                   |     16795 |     15359 |     14511 |     13895 |     13207 |     11431 |      5787 |     13674 |
|                    Δ                     |     16403 |     14996 |     14157 |     13548 |     12864 |     11107 |      5467 |     13319 |
|              Improvement %               |      4184 |      4131 |      3999 |      3904 |      3750 |      3428 |      1708 |     13319 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        38 |        46 |        53 |        58 |        60 |        60 |       355 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13674 |
|                    Δ                     |         0 |        -7 |       -15 |       -22 |       -27 |       -29 |       -29 |     13319 |
|              Improvement %               |         0 |        18 |        33 |        42 |        47 |        48 |        48 |     13319 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       355 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     13319 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13319 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       355 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     13319 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13319 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       355 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     13319 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     13319 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       355 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13674 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     13319 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     13319 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     79578 |     79626 |     79692 |     79692 |     79692 |     84476 |     84755 |       355 |
|                  jbird                   |      1984 |      1985 |      1985 |      1985 |      1985 |      2000 |      2246 |     13674 |
|                    Δ                     |    -77594 |    -77641 |    -77707 |    -77707 |    -77707 |    -82476 |    -82509 |     13319 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |     13319 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       355 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     13319 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13319 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     58040 |     58458 |     58819 |     59146 |     59802 |     59986 |     59986 |        17 |
|                  jbird                   |      3673 |      3871 |      3940 |      4008 |      4069 |      4143 |      4168 |       254 |
|                    Δ                     |    -54367 |    -54587 |    -54879 |    -55138 |    -55733 |    -55843 |    -55818 |       237 |
|              Improvement %               |        94 |        93 |        93 |        93 |        93 |        93 |        93 |       237 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     58005 |     58425 |     58786 |     59081 |     59736 |     59952 |     59952 |        17 |
|                  jbird                   |      3669 |      3869 |      3942 |      4008 |      4063 |      4145 |      4174 |       254 |
|                    Δ                     |    -54336 |    -54556 |    -54844 |    -55073 |    -55673 |    -55807 |    -55778 |       237 |
|              Improvement %               |        94 |        93 |        93 |        93 |        93 |        93 |        93 |       237 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |        17 |
|                  jbird                   |       272 |       258 |       254 |       250 |       246 |       241 |       240 |       254 |
|                    Δ                     |       255 |       241 |       237 |       233 |       229 |       224 |       223 |       237 |
|              Improvement %               |      1500 |      1418 |      1394 |      1371 |      1347 |      1318 |      1312 |       237 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        91 |       125 |       160 |       185 |       194 |       194 |        17 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       254 |
|                    Δ                     |       -20 |       -53 |       -87 |      -122 |      -147 |      -156 |      -156 |       237 |
|              Improvement %               |        36 |        58 |        70 |        76 |        79 |        80 |        80 |       237 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        17 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       237 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       237 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        17 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       237 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       237 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        17 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       254 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       237 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       237 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        17 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       254 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       237 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       237 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1698 |      1698 |      1698 |      1698 |      1698 |      1698 |      1698 |        17 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       132 |       133 |       254 |
|                    Δ                     |     -1566 |     -1566 |     -1566 |     -1566 |     -1566 |     -1566 |     -1565 |       237 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |       237 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        17 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       254 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       237 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       237 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       117 |       136 |       138 |       144 |       151 |       168 |       246 |      6979 |
|                  jbird                   |        20 |        21 |        22 |        22 |        22 |        31 |        71 |     39664 |
|                    Δ                     |       -97 |      -115 |      -116 |      -122 |      -129 |      -137 |      -175 |     32685 |
|              Improvement %               |        83 |        85 |        84 |        85 |        85 |        82 |        71 |     32685 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       119 |       138 |       140 |       146 |       152 |       167 |       248 |      6979 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        33 |        63 |     39664 |
|                    Δ                     |       -97 |      -116 |      -117 |      -122 |      -128 |      -134 |      -185 |     32685 |
|              Improvement %               |        82 |        84 |        84 |        84 |        84 |        80 |        75 |     32685 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8532 |      7367 |      7243 |      6935 |      6651 |      5947 |      4057 |      6979 |
|                  jbird                   |     49898 |     48511 |     46271 |     45471 |     44639 |     32223 |     14168 |     39664 |
|                    Δ                     |     41366 |     41144 |     39028 |     38536 |     37988 |     26276 |     10111 |     32685 |
|              Improvement %               |       485 |       558 |       539 |       556 |       571 |       442 |       249 |     32685 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        43 |        56 |        69 |        77 |        81 |        82 |      6979 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     39664 |
|                    Δ                     |         0 |       -12 |       -25 |       -38 |       -46 |       -50 |       -51 |     32685 |
|              Improvement %               |         0 |        28 |        45 |        55 |        60 |        62 |        62 |     32685 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6979 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     32685 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32685 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6979 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     32685 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32685 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6979 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     32685 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     32685 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6979 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39664 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     32685 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     32685 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3008 |      3009 |      3015 |      3017 |      3023 |      3135 |      3183 |      6979 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       595 |     39664 |
|                    Δ                     |     -2451 |     -2451 |     -2457 |     -2458 |     -2464 |     -2567 |     -2588 |     32685 |
|              Improvement %               |        81 |        81 |        81 |        81 |        82 |        82 |        81 |     32685 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6979 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     32685 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     32685 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1593 |      1808 |      1851 |      1892 |      1924 |      2066 |      2107 |       540 |
|                  jbird                   |        52 |        55 |        57 |        58 |        61 |        73 |       153 |     16467 |
|                    Δ                     |     -1541 |     -1753 |     -1794 |     -1834 |     -1863 |     -1993 |     -1954 |     15927 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     15927 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1594 |      1809 |      1851 |      1893 |      1924 |      2059 |      2101 |       540 |
|                  jbird                   |        53 |        56 |        58 |        60 |        63 |        73 |       137 |     16467 |
|                    Δ                     |     -1541 |     -1753 |     -1793 |     -1833 |     -1861 |     -1986 |     -1964 |     15927 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     15927 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       628 |       553 |       540 |       529 |       520 |       484 |       475 |       540 |
|                  jbird                   |     19339 |     18335 |     17679 |     17343 |     16495 |     13671 |      6532 |     16467 |
|                    Δ                     |     18711 |     17782 |     17139 |     16814 |     15975 |     13187 |      6057 |     15927 |
|              Improvement %               |      2979 |      3216 |      3174 |      3178 |      3072 |      2725 |      1275 |     15927 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        43 |        54 |        66 |        74 |        78 |        79 |       540 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16467 |
|                    Δ                     |         0 |       -12 |       -23 |       -35 |       -43 |       -47 |       -48 |     15927 |
|              Improvement %               |         0 |        28 |        43 |        53 |        58 |        60 |        61 |     15927 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       540 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     15927 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15927 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       540 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     15927 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15927 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       540 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     15927 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     15927 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       540 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16467 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     15927 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     15927 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     50719 |     50758 |     50790 |     50790 |     50823 |     53707 |     53909 |       540 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1642 |      1815 |     16467 |
|                    Δ                     |    -49093 |    -49132 |    -49164 |    -49164 |    -49197 |    -52065 |    -52094 |     15927 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     15927 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       540 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     15927 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     15927 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1115 |      1209 |      1238 |      1265 |      1284 |      1341 |      1380 |       807 |
|                  jbird                   |        34 |        35 |        37 |        38 |        40 |        50 |       112 |     24618 |
|                    Δ                     |     -1081 |     -1174 |     -1201 |     -1227 |     -1244 |     -1291 |     -1268 |     23811 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        92 |     23811 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1117 |      1209 |      1239 |      1266 |      1284 |      1342 |      1381 |       807 |
|                  jbird                   |        36 |        37 |        39 |        39 |        42 |        51 |        93 |     24618 |
|                    Δ                     |     -1081 |     -1172 |     -1200 |     -1227 |     -1242 |     -1291 |     -1288 |     23811 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     23811 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       897 |       827 |       808 |       791 |       779 |       746 |       725 |       807 |
|                  jbird                   |     29197 |     28207 |     27103 |     26639 |     25135 |     20047 |      8925 |     24618 |
|                    Δ                     |     28300 |     27380 |     26295 |     25848 |     24356 |     19301 |      8200 |     23811 |
|              Improvement %               |      3155 |      3311 |      3254 |      3268 |      3127 |      2587 |      1131 |     23811 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        56 |        82 |       107 |       123 |       132 |       133 |       807 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24618 |
|                    Δ                     |         0 |       -25 |       -51 |       -76 |       -92 |      -101 |      -102 |     23811 |
|              Improvement %               |         0 |        45 |        62 |        71 |        75 |        77 |        77 |     23811 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23811 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23811 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     23811 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23811 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       807 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     23811 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23811 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       807 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24618 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     23811 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     23811 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     32613 |     32637 |     32653 |     32670 |     32686 |     34374 |     34655 |       807 |
|                  jbird                   |      1135 |      1135 |      1136 |      1136 |      1136 |      1145 |      1205 |     24618 |
|                    Δ                     |    -31478 |    -31502 |    -31517 |    -31534 |    -31550 |    -33229 |    -33450 |     23811 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     23811 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       807 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     23811 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23811 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     89000 |     92927 |     95679 |     99391 |    104767 |    121087 |    180667 |      9898 |
|                  jbird                   |      7375 |      7711 |      8003 |      8215 |      8335 |     10671 |     59583 |     85560 |
|                    Δ                     |    -81625 |    -85216 |    -87676 |    -91176 |    -96432 |   -110416 |   -121084 |     75662 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        91 |        67 |     75662 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     90667 |     94719 |     97471 |    101375 |    106751 |    119871 |    157875 |      9898 |
|                  jbird                   |      9041 |      9463 |      9839 |     10047 |     10255 |     14215 |     64001 |     85560 |
|                    Δ                     |    -81626 |    -85256 |    -87632 |    -91328 |    -96496 |   -105656 |    -93874 |     75662 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        59 |     75662 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        10 |        10 |        10 |         8 |         6 |      9898 |
|                  jbird                   |       136 |       130 |       125 |       122 |       120 |        94 |        17 |     85560 |
|                    Δ                     |       125 |       119 |       115 |       112 |       110 |        86 |        11 |     75662 |
|              Improvement %               |      1136 |      1082 |      1150 |      1120 |      1100 |      1075 |       183 |     75662 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       185 |       349 |       510 |       606 |       661 |       669 |      9898 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     85560 |
|                    Δ                     |         0 |      -154 |      -318 |      -479 |      -575 |      -630 |      -638 |     75662 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     75662 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9898 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     75662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75662 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9898 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     75662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75662 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9898 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     75662 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     75662 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9898 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     85560 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     75662 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     75662 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2529 |      2546 |      2554 |      2564 |      2578 |      2632 |      2757 |      9898 |
|                  jbird                   |       204 |       205 |       205 |       205 |       205 |       209 |       236 |     85560 |
|                    Δ                     |     -2325 |     -2341 |     -2349 |     -2359 |     -2373 |     -2423 |     -2521 |     75662 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     75662 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9898 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     75662 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     75662 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8028 |      8184 |      8262 |      8327 |      8413 |      8782 |      8817 |       121 |
|                  jbird                   |       637 |       674 |       688 |       700 |       713 |       741 |       893 |      1445 |
|                    Δ                     |     -7391 |     -7510 |     -7574 |     -7627 |     -7700 |     -8041 |     -7924 |      1324 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        90 |      1324 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8029 |      8180 |      8253 |      8315 |      8405 |      8782 |      8820 |       121 |
|                  jbird                   |       639 |       676 |       690 |       701 |       713 |       742 |       895 |      1445 |
|                    Δ                     |     -7390 |     -7504 |     -7563 |     -7614 |     -7692 |     -8040 |     -7925 |      1324 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        90 |      1324 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       122 |       121 |       120 |       119 |       114 |       113 |       121 |
|                  jbird                   |      1570 |      1484 |      1453 |      1430 |      1404 |      1349 |      1120 |      1445 |
|                    Δ                     |      1445 |      1362 |      1332 |      1310 |      1285 |      1235 |      1007 |      1324 |
|              Improvement %               |      1156 |      1116 |      1101 |      1092 |      1080 |      1083 |       891 |      1324 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        59 |        83 |       109 |       124 |       132 |       134 |       121 |
|                  jbird                   |        32 |        32 |        33 |        33 |        33 |        33 |        33 |      1445 |
|                    Δ                     |        -1 |       -27 |       -50 |       -76 |       -91 |       -99 |      -101 |      1324 |
|              Improvement %               |         3 |        46 |        60 |        70 |        73 |        75 |        75 |      1324 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       121 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1324 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1324 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       121 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1324 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1324 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       121 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1324 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1324 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       121 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1445 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1324 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1324 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       197 |       197 |       197 |       197 |       197 |       204 |       206 |       121 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1445 |
|                    Δ                     |      -181 |      -181 |      -181 |      -181 |      -181 |      -187 |      -189 |      1324 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1324 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       121 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1324 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1324 |

<p>
</details>

