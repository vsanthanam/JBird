
## Comparing results between 'foundation' and 'jbird'

```
Host 'Kepler.local' with 15 'arm64' processors with 24 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## DecodeBenchmarks

### Decode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3497 |      3594 |      3645 |      3680 |      3721 |      4030 |      4363 |       274 |
|                  jbird                   |      1276 |      1305 |      1324 |      1346 |      1362 |      1659 |      1916 |       748 |
|                    Δ                     |     -2221 |     -2289 |     -2321 |     -2334 |     -2359 |     -2371 |     -2447 |       474 |
|              Improvement %               |        64 |        64 |        64 |        63 |        63 |        59 |        56 |       474 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3502 |      3594 |      3643 |      3680 |      3723 |      4033 |      4367 |       274 |
|                  jbird                   |      1278 |      1307 |      1325 |      1348 |      1362 |      1668 |      1920 |       748 |
|                    Δ                     |     -2224 |     -2287 |     -2318 |     -2332 |     -2361 |     -2365 |     -2447 |       474 |
|              Improvement %               |        64 |        64 |        64 |        63 |        63 |        59 |        56 |       474 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       286 |       278 |       274 |       272 |       269 |       248 |       229 |       274 |
|                  jbird                   |       784 |       767 |       756 |       743 |       735 |       603 |       522 |       748 |
|                    Δ                     |       498 |       489 |       482 |       471 |       466 |       355 |       293 |       474 |
|              Improvement %               |       174 |       176 |       176 |       173 |       173 |       143 |       128 |       474 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        28 |        28 |        28 |        28 |        28 |        28 |       274 |
|                  jbird                   |        27 |        28 |        28 |        28 |        28 |        28 |        28 |       748 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       748 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       748 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       274 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       748 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       474 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       474 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       274 |
|                  jbird                   |      3742 |      3742 |      3742 |      3742 |      3742 |      3742 |      3742 |       748 |
|                    Δ                     |      -850 |      -850 |      -850 |      -850 |      -850 |      -850 |      -850 |       474 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       474 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       105 |       106 |       106 |       106 |       106 |       107 |       108 |       274 |
|                  jbird                   |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       748 |
|                    Δ                     |       -68 |       -69 |       -69 |       -69 |       -69 |       -70 |       -71 |       474 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       474 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       274 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       748 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       474 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       474 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       865 |       897 |       907 |       920 |       935 |      1008 |      1146 |      1092 |
|                  jbird                   |       326 |       334 |       337 |       344 |       350 |       407 |      4876 |      2884 |
|                    Δ                     |      -539 |      -563 |      -570 |      -576 |      -585 |      -601 |      3730 |      1792 |
|              Improvement %               |        62 |        63 |        63 |        63 |        63 |        60 |      -325 |      1792 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       867 |       899 |       909 |       921 |       933 |      1000 |      1076 |      1092 |
|                  jbird                   |       328 |       335 |       339 |       346 |       352 |       395 |       736 |      2884 |
|                    Δ                     |      -539 |      -564 |      -570 |      -575 |      -581 |      -605 |      -340 |      1792 |
|              Improvement %               |        62 |        63 |        63 |        62 |        62 |        60 |        32 |      1792 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1156 |      1115 |      1103 |      1088 |      1070 |       992 |       873 |      1092 |
|                  jbird                   |      3065 |      2997 |      2967 |      2911 |      2853 |      2461 |       205 |      2884 |
|                    Δ                     |      1909 |      1882 |      1864 |      1823 |      1783 |      1469 |      -668 |      1792 |
|              Improvement %               |       165 |       169 |       169 |       168 |       167 |       148 |       -77 |      1792 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1092 |
|                  jbird                   |        26 |        26 |        26 |        26 |        27 |        27 |        27 |      2884 |
|                    Δ                     |         0 |         0 |         0 |         0 |         1 |         1 |         1 |      1792 |
|              Improvement %               |         0 |         0 |         0 |         0 |        -4 |        -4 |        -4 |      1792 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1092 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2884 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1792 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1792 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1092 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2884 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1792 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1792 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1092 |
|                  jbird                   |      2644 |      2644 |      2644 |      2644 |      2644 |      2644 |      2644 |      2884 |
|                    Δ                     |     -2391 |     -2391 |     -2391 |     -2391 |     -2391 |     -2391 |     -2391 |      1792 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      1792 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1092 |
|                  jbird                   |       931 |       931 |       931 |       931 |       931 |       931 |       931 |      2884 |
|                    Δ                     |      -352 |      -352 |      -352 |      -352 |      -352 |      -352 |      -352 |      1792 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |      1792 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     26238 |     26247 |     26247 |     26247 |     26264 |     26722 |     26888 |      1092 |
|                  jbird                   |      9203 |      9208 |      9208 |      9208 |      9216 |      9298 |      9461 |      2884 |
|                    Δ                     |    -17035 |    -17039 |    -17039 |    -17039 |    -17048 |    -17424 |    -17427 |      1792 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |      1792 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1092 |
|                  jbird                   |      2644 |      2644 |      2644 |      2644 |      2644 |      2644 |      2644 |      2884 |
|                    Δ                     |     -2391 |     -2391 |     -2391 |     -2391 |     -2391 |     -2391 |     -2391 |      1792 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      1792 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1764 |      1831 |      1862 |      1924 |      1957 |      2103 |      2207 |       531 |
|                  jbird                   |       657 |       670 |       679 |       689 |       698 |       717 |      6161 |      1453 |
|                    Δ                     |     -1107 |     -1161 |     -1183 |     -1235 |     -1259 |     -1386 |      3954 |       922 |
|              Improvement %               |        63 |        63 |        64 |        64 |        64 |        66 |      -179 |       922 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1765 |      1833 |      1861 |      1925 |      1959 |      2099 |      2213 |       531 |
|                  jbird                   |       659 |       672 |       681 |       690 |       699 |       714 |       760 |      1453 |
|                    Δ                     |     -1106 |     -1161 |     -1180 |     -1235 |     -1260 |     -1385 |     -1453 |       922 |
|              Improvement %               |        63 |        63 |        63 |        64 |        64 |        66 |        66 |       922 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       567 |       546 |       537 |       520 |       511 |       475 |       453 |       531 |
|                  jbird                   |      1521 |      1494 |      1472 |      1453 |      1433 |      1396 |       162 |      1453 |
|                    Δ                     |       954 |       948 |       935 |       933 |       922 |       921 |      -291 |       922 |
|              Improvement %               |       168 |       174 |       174 |       179 |       180 |       194 |       -64 |       922 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       531 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |      1453 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       922 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       922 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       531 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1453 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       922 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       922 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       531 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1453 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       922 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       922 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |       531 |
|                  jbird                   |      5273 |      5273 |      5273 |      5273 |      5273 |      5273 |      5273 |      1453 |
|                    Δ                     |     -4767 |     -4767 |     -4767 |     -4767 |     -4767 |     -4767 |     -4767 |       922 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       922 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       531 |
|                  jbird                   |      1863 |      1863 |      1863 |      1863 |      1863 |      1863 |      1863 |      1453 |
|                    Δ                     |      -523 |      -523 |      -523 |      -523 |      -523 |      -523 |      -523 |       922 |
|              Improvement %               |        22 |        22 |        22 |        22 |        22 |        22 |        22 |       922 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        53 |        53 |        53 |        53 |        53 |        54 |        54 |       531 |
|                  jbird                   |        18 |        18 |        18 |        18 |        18 |        18 |        19 |      1453 |
|                    Δ                     |       -35 |       -35 |       -35 |       -35 |       -35 |       -36 |       -35 |       922 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        67 |        65 |       922 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |     10040 |       531 |
|                  jbird                   |      5273 |      5273 |      5273 |      5273 |      5273 |      5273 |      5273 |      1453 |
|                    Δ                     |     -4767 |     -4767 |     -4767 |     -4767 |     -4767 |     -4767 |     -4767 |       922 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       922 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17799 |     17940 |     18170 |     19087 |     19317 |     19511 |     19511 |        55 |
|                  jbird                   |      6642 |      6767 |      6881 |      6984 |      7148 |      7553 |      7589 |       145 |
|                    Δ                     |    -11157 |    -11173 |    -11289 |    -12103 |    -12169 |    -11958 |    -11922 |        90 |
|              Improvement %               |        63 |        62 |        62 |        63 |        63 |        61 |        61 |        90 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17788 |     17940 |     18153 |     19087 |     19317 |     19502 |     19502 |        55 |
|                  jbird                   |      6636 |      6767 |      6881 |      6984 |      7143 |      7549 |      7583 |       145 |
|                    Δ                     |    -11152 |    -11173 |    -11272 |    -12103 |    -12174 |    -11953 |    -11919 |        90 |
|              Improvement %               |        63 |        62 |        62 |        63 |        63 |        61 |        61 |        90 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        56 |        55 |        52 |        52 |        51 |        51 |        55 |
|                  jbird                   |       151 |       148 |       145 |       143 |       140 |       132 |       132 |       145 |
|                    Δ                     |        95 |        92 |        90 |        91 |        88 |        81 |        81 |        90 |
|              Improvement %               |       170 |       164 |       164 |       175 |       169 |       159 |       159 |        90 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        38 |        39 |        39 |        39 |        39 |        39 |        39 |        55 |
|                  jbird                   |        35 |        37 |        37 |        37 |        37 |        37 |        37 |       145 |
|                    Δ                     |        -3 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        90 |
|              Improvement %               |         8 |         5 |         5 |         5 |         5 |         5 |         5 |        90 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        55 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       145 |
|                    Δ                     |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |        90 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        90 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        55 |
|                  jbird                   |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       145 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        90 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |        90 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       521 |       521 |       521 |       521 |       522 |       525 |       525 |        55 |
|                  jbird                   |       183 |       184 |       184 |       184 |       184 |       185 |       186 |       145 |
|                    Δ                     |      -338 |      -337 |      -337 |      -337 |      -338 |      -340 |      -339 |        90 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |        90 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        55 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       145 |
|                    Δ                     |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |        90 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        90 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       220 |       229 |       233 |       238 |       249 |       270 |       296 |      4178 |
|                  jbird                   |        84 |        86 |        87 |        88 |        93 |       105 |       131 |     10919 |
|                    Δ                     |      -136 |      -143 |      -146 |      -150 |      -156 |      -165 |      -165 |      6741 |
|              Improvement %               |        62 |        62 |        63 |        63 |        63 |        61 |        56 |      6741 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       222 |       231 |       235 |       240 |       250 |       270 |       298 |      4178 |
|                  jbird                   |        86 |        87 |        88 |        90 |        95 |       103 |       123 |     10919 |
|                    Δ                     |      -136 |      -144 |      -147 |      -150 |      -155 |      -167 |      -175 |      6741 |
|              Improvement %               |        61 |        62 |        63 |        62 |        62 |        62 |        59 |      6741 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4540 |      4367 |      4295 |      4203 |      4019 |      3713 |      3376 |      4178 |
|                  jbird                   |     11887 |     11663 |     11535 |     11319 |     10711 |      9535 |      7643 |     10919 |
|                    Δ                     |      7347 |      7296 |      7240 |      7116 |      6692 |      5822 |      4267 |      6741 |
|              Improvement %               |       162 |       167 |       169 |       169 |       167 |       157 |       126 |      6741 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      4178 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |     10919 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      6741 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |      6741 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4178 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10919 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6741 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4178 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10919 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6741 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4178 |
|                  jbird                   |       668 |       668 |       668 |       668 |       668 |       668 |       668 |     10919 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -605 |      -605 |      -605 |      6741 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      6741 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4178 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |     10919 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      6741 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      6741 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6580 |      6582 |      6582 |      6582 |      6582 |      6701 |      6783 |      4178 |
|                  jbird                   |      2311 |      2312 |      2312 |      2312 |      2312 |      2341 |      2362 |     10919 |
|                    Δ                     |     -4269 |     -4270 |     -4270 |     -4270 |     -4270 |     -4360 |     -4421 |      6741 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |      6741 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4178 |
|                  jbird                   |       668 |       668 |       668 |       668 |       668 |       668 |       668 |     10919 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -605 |      -605 |      -605 |      6741 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      6741 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1276 |      1312 |      1329 |      1351 |      1632 |      1679 |      1695 |       724 |
|                  jbird                   |        35 |        37 |        37 |        38 |        38 |        43 |       246 |     24675 |
|                    Δ                     |     -1241 |     -1275 |     -1292 |     -1313 |     -1594 |     -1636 |     -1449 |     23951 |
|              Improvement %               |        97 |        97 |        97 |        97 |        98 |        97 |        85 |     23951 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1277 |      1314 |      1330 |      1353 |      1630 |      1682 |      1696 |       724 |
|                  jbird                   |        37 |        38 |        39 |        39 |        40 |        46 |       241 |     24675 |
|                    Δ                     |     -1240 |     -1276 |     -1291 |     -1314 |     -1590 |     -1636 |     -1455 |     23951 |
|              Improvement %               |        97 |        97 |        97 |        97 |        98 |        97 |        86 |     23951 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       784 |       763 |       753 |       740 |       613 |       595 |       590 |       724 |
|                  jbird                   |     28437 |     27343 |     26879 |     26527 |     26271 |     23151 |      4064 |     24675 |
|                    Δ                     |     27653 |     26580 |     26126 |     25787 |     25658 |     22556 |      3474 |     23951 |
|              Improvement %               |      3527 |      3484 |      3470 |      3485 |      4186 |      3791 |       589 |     23951 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       724 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     24675 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23951 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23951 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       724 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24675 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23951 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23951 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       724 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24675 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23951 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23951 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       724 |
|                  jbird                   |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24675 |
|                    Δ                     |    -20029 |    -20029 |    -20029 |    -20029 |    -20029 |    -20029 |    -20029 |     23951 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23951 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       724 |
|                  jbird                   |       375 |       375 |       375 |       375 |       375 |       375 |       375 |     24675 |
|                    Δ                     |     -1411 |     -1411 |     -1411 |     -1411 |     -1411 |     -1411 |     -1411 |     23951 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     23951 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     42030 |     42041 |     42041 |     42041 |     42074 |     42729 |     42862 |       724 |
|                  jbird                   |      1263 |      1264 |      1264 |      1264 |      1264 |      1267 |      1375 |     24675 |
|                    Δ                     |    -40767 |    -40777 |    -40777 |    -40777 |    -40810 |    -41462 |    -41487 |     23951 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     23951 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       724 |
|                  jbird                   |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24675 |
|                    Δ                     |    -20029 |    -20029 |    -20029 |    -20029 |    -20029 |    -20029 |    -20029 |     23951 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23951 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     30570 |     31015 |     31523 |     32506 |     34144 |     35322 |     35322 |        32 |
|                  jbird                   |      6042 |      6111 |      6156 |      6234 |      6300 |      6590 |      6593 |       162 |
|                    Δ                     |    -24528 |    -24904 |    -25367 |    -26272 |    -27844 |    -28732 |    -28729 |       130 |
|              Improvement %               |        80 |        80 |        80 |        81 |        82 |        81 |        81 |       130 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     30566 |     30999 |     31523 |     32489 |     34144 |     35325 |     35325 |        32 |
|                  jbird                   |      6038 |      6111 |      6156 |      6234 |      6296 |      6590 |      6595 |       162 |
|                    Δ                     |    -24528 |    -24888 |    -25367 |    -26255 |    -27848 |    -28735 |    -28730 |       130 |
|              Improvement %               |        80 |        80 |        80 |        81 |        82 |        81 |        81 |       130 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        32 |        32 |        30 |        29 |        28 |        28 |        32 |
|                  jbird                   |       166 |       164 |       162 |       160 |       159 |       152 |       152 |       162 |
|                    Δ                     |       133 |       132 |       130 |       130 |       130 |       124 |       124 |       130 |
|              Improvement %               |       403 |       412 |       406 |       433 |       448 |       443 |       443 |       130 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        34 |        34 |        34 |        34 |        34 |        32 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       162 |
|                    Δ                     |        -2 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       130 |
|              Improvement %               |         6 |         3 |         3 |         3 |         3 |         3 |         3 |       130 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        32 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       130 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       130 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        32 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       130 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       130 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        32 |
|                  jbird                   |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       162 |
|                    Δ                     |      -389 |      -389 |      -389 |      -389 |      -389 |      -389 |      -389 |       130 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |       130 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     32436 |     32436 |     32436 |     32436 |     32436 |     32436 |     32436 |        32 |
|                  jbird                   |      8566 |      8566 |      8566 |      8566 |      8566 |      8566 |      8566 |       162 |
|                    Δ                     |    -23870 |    -23870 |    -23870 |    -23870 |    -23870 |    -23870 |    -23870 |       130 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |       130 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       924 |       924 |       924 |       924 |       924 |       924 |       924 |        32 |
|                  jbird                   |       197 |       197 |       197 |       197 |       197 |       205 |       205 |       162 |
|                    Δ                     |      -727 |      -727 |      -727 |      -727 |      -727 |      -719 |      -719 |       130 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        78 |        78 |       130 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        32 |
|                  jbird                   |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       162 |
|                    Δ                     |      -389 |      -389 |      -389 |      -389 |      -389 |      -389 |      -389 |       130 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |       130 |

<p>
</details>

### Decode (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4948 |      4993 |      5038 |      5079 |      5313 |      5322 |       200 |
|                  jbird                   |      3113 |      3160 |      3185 |      3205 |      3226 |      3336 |      3580 |       314 |
|                    Δ                     |     -1751 |     -1788 |     -1808 |     -1833 |     -1853 |     -1977 |     -1742 |       114 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        37 |        33 |       114 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4869 |      4948 |      4989 |      5042 |      5075 |      5321 |      5324 |       200 |
|                  jbird                   |      3115 |      3158 |      3185 |      3207 |      3226 |      3338 |      3583 |       314 |
|                    Δ                     |     -1754 |     -1790 |     -1804 |     -1835 |     -1849 |     -1983 |     -1741 |       114 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        37 |        33 |       114 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       202 |       200 |       198 |       197 |       188 |       188 |       200 |
|                  jbird                   |       321 |       317 |       314 |       312 |       310 |       300 |       279 |       314 |
|                    Δ                     |       115 |       115 |       114 |       114 |       113 |       112 |        91 |       114 |
|              Improvement %               |        56 |        57 |        57 |        58 |        57 |        60 |        48 |       114 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        29 |        29 |        29 |        29 |        29 |        29 |       200 |
|                  jbird                   |        26 |        28 |        28 |        28 |        28 |        28 |        28 |       314 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       114 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |       114 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       114 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       114 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       114 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       114 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       200 |
|                  jbird                   |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       314 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       114 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       114 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6306 |      6306 |      6306 |      6306 |      6306 |      6306 |      6306 |       200 |
|                  jbird                   |      4431 |      4431 |      4431 |      4431 |      4431 |      4431 |      4431 |       314 |
|                    Δ                     |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |       114 |
|              Improvement %               |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       114 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       140 |       140 |       140 |       140 |       140 |       141 |       142 |       200 |
|                  jbird                   |        88 |        88 |        88 |        88 |        88 |        90 |        90 |       314 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -51 |       -52 |       114 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        36 |        37 |       114 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       200 |
|                  jbird                   |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       314 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       114 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       114 |

<p>
</details>

### Decode (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1426 |      1444 |      1453 |      1463 |      1475 |      1516 |      1612 |       685 |
|                  jbird                   |       302 |       314 |       318 |       326 |       348 |       413 |       519 |      3040 |
|                    Δ                     |     -1124 |     -1130 |     -1135 |     -1137 |     -1127 |     -1103 |     -1093 |      2355 |
|              Improvement %               |        79 |        78 |        78 |        78 |        76 |        73 |        68 |      2355 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1428 |      1446 |      1455 |      1464 |      1474 |      1518 |      1614 |       685 |
|                  jbird                   |       304 |       316 |       320 |       328 |       348 |       414 |       522 |      3040 |
|                    Δ                     |     -1124 |     -1130 |     -1135 |     -1136 |     -1126 |     -1104 |     -1092 |      2355 |
|              Improvement %               |        79 |        78 |        78 |        78 |        76 |        73 |        68 |      2355 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       701 |       693 |       688 |       684 |       679 |       660 |       620 |       685 |
|                  jbird                   |      3312 |      3185 |      3143 |      3065 |      2873 |      2423 |      1926 |      3040 |
|                    Δ                     |      2611 |      2492 |      2455 |      2381 |      2194 |      1763 |      1306 |      2355 |
|              Improvement %               |       372 |       360 |       357 |       348 |       323 |       267 |       211 |      2355 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       685 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      3040 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |      2355 |
|              Improvement %               |         4 |         0 |         0 |         0 |         0 |         0 |         0 |      2355 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       685 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3040 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2355 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       685 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3040 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2355 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |       685 |
|                  jbird                   |       904 |       904 |       904 |       904 |       904 |       904 |       904 |      3040 |
|                    Δ                     |     -5393 |     -5393 |     -5393 |     -5393 |     -5393 |     -5393 |     -5393 |      2355 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        86 |        86 |      2355 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       823 |       823 |       823 |       823 |       823 |       823 |       823 |       685 |
|                  jbird                   |       989 |       989 |       989 |       989 |       989 |       989 |       989 |      3040 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |      2355 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      2355 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     35927 |     35946 |     35946 |     35946 |     35946 |     36012 |     36105 |       685 |
|                  jbird                   |      6971 |      6975 |      6975 |      6975 |      6975 |      6992 |      7054 |      3040 |
|                    Δ                     |    -28956 |    -28971 |    -28971 |    -28971 |    -28971 |    -29020 |    -29051 |      2355 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        80 |      2355 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |      6297 |       685 |
|                  jbird                   |       904 |       904 |       904 |       904 |       904 |       904 |       904 |      3040 |
|                    Δ                     |     -5393 |     -5393 |     -5393 |     -5393 |     -5393 |     -5393 |     -5393 |      2355 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        86 |        86 |      2355 |

<p>
</details>

### Decode (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5671 |      5743 |      5771 |      5800 |      5837 |      6124 |      6193 |       173 |
|                  jbird                   |      2434 |      2505 |      2527 |      2548 |      2570 |      2753 |      2876 |       395 |
|                    Δ                     |     -3237 |     -3238 |     -3244 |     -3252 |     -3267 |     -3371 |     -3317 |       222 |
|              Improvement %               |        57 |        56 |        56 |        56 |        56 |        55 |        54 |       222 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5663 |      5743 |      5767 |      5800 |      5837 |      6128 |      6196 |       173 |
|                  jbird                   |      2436 |      2507 |      2527 |      2546 |      2570 |      2744 |      2879 |       395 |
|                    Δ                     |     -3227 |     -3236 |     -3240 |     -3254 |     -3267 |     -3384 |     -3317 |       222 |
|              Improvement %               |        57 |        56 |        56 |        56 |        56 |        55 |        54 |       222 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       176 |       174 |       173 |       172 |       171 |       163 |       161 |       173 |
|                  jbird                   |       411 |       399 |       396 |       393 |       389 |       364 |       348 |       395 |
|                    Δ                     |       235 |       225 |       223 |       221 |       218 |       201 |       187 |       222 |
|              Improvement %               |       134 |       129 |       129 |       128 |       127 |       123 |       116 |       222 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        29 |        29 |        29 |        29 |        29 |        29 |       173 |
|                  jbird                   |        26 |        28 |        28 |        28 |        28 |        28 |        28 |       395 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       222 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |       222 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       395 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       222 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       222 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       395 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       222 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       222 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17679 |     17679 |     17679 |     17679 |     17679 |     17679 |     17679 |       173 |
|                  jbird                   |      7519 |      7519 |      7519 |      7519 |      7519 |      7519 |      7519 |       395 |
|                    Δ                     |    -10160 |    -10160 |    -10160 |    -10160 |    -10160 |    -10160 |    -10160 |       222 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        57 |       222 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5357 |      5357 |      5357 |      5357 |      5357 |      5357 |      5357 |       173 |
|                  jbird                   |      2849 |      2849 |      2849 |      2849 |      2849 |      2849 |      2849 |       395 |
|                    Δ                     |     -2508 |     -2508 |     -2508 |     -2508 |     -2508 |     -2508 |     -2508 |       222 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       222 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       142 |       142 |       142 |       142 |       142 |       145 |       147 |       173 |
|                  jbird                   |        48 |        48 |        48 |        48 |        48 |        49 |        50 |       395 |
|                    Δ                     |       -94 |       -94 |       -94 |       -94 |       -94 |       -96 |       -97 |       222 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       222 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     17679 |     17679 |     17679 |     17679 |     17679 |     17679 |     17679 |       173 |
|                  jbird                   |      7519 |      7519 |      7519 |      7519 |      7519 |      7519 |      7519 |       395 |
|                    Δ                     |    -10160 |    -10160 |    -10160 |    -10160 |    -10160 |    -10160 |    -10160 |       222 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        57 |       222 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       785 |       809 |       828 |       848 |       869 |       930 |       943 |      1196 |
|                  jbird                   |        29 |        29 |        30 |        30 |        30 |        34 |        62 |     30184 |
|                    Δ                     |      -756 |      -780 |      -798 |      -818 |      -839 |      -896 |      -881 |     28988 |
|              Improvement %               |        96 |        96 |        96 |        96 |        97 |        96 |        93 |     28988 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       786 |       811 |       829 |       849 |       871 |       935 |       945 |      1196 |
|                  jbird                   |        30 |        31 |        31 |        31 |        32 |        36 |        56 |     30184 |
|                    Δ                     |      -756 |      -780 |      -798 |      -818 |      -839 |      -899 |      -889 |     28988 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     28988 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1274 |      1236 |      1208 |      1179 |      1150 |      1075 |      1060 |      1196 |
|                  jbird                   |     34682 |     33951 |     33759 |     33567 |     33407 |     29823 |     16086 |     30184 |
|                    Δ                     |     33408 |     32715 |     32551 |     32388 |     32257 |     28748 |     15026 |     28988 |
|              Improvement %               |      2622 |      2647 |      2695 |      2747 |      2805 |      2674 |      1418 |     28988 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      1196 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     30184 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28988 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28988 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1196 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30184 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28988 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28988 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1196 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30184 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28988 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28988 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1196 |
|                  jbird                   |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     30184 |
|                    Δ                     |    -11429 |    -11429 |    -11429 |    -11429 |    -11429 |    -11429 |    -11429 |     28988 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     28988 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1196 |
|                  jbird                   |       210 |       210 |       210 |       210 |       210 |       210 |       210 |     30184 |
|                    Δ                     |      -865 |      -865 |      -865 |      -865 |      -865 |      -865 |      -865 |     28988 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     28988 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     24772 |     24773 |     24773 |     24773 |     24789 |     25166 |     25308 |      1196 |
|                  jbird                   |       855 |       855 |       855 |       855 |       855 |       855 |       918 |     30184 |
|                    Δ                     |    -23917 |    -23918 |    -23918 |    -23918 |    -23934 |    -24311 |    -24390 |     28988 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     28988 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1196 |
|                  jbird                   |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     30184 |
|                    Δ                     |    -11429 |    -11429 |    -11429 |    -11429 |    -11429 |    -11429 |    -11429 |     28988 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     28988 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       443 |       456 |       460 |       465 |       481 |       534 |       558 |      2134 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        31 |        70 |     33149 |
|                    Δ                     |      -417 |      -429 |      -433 |      -438 |      -454 |      -503 |      -488 |     31015 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        87 |     31015 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       445 |       457 |       462 |       467 |       478 |       535 |       559 |      2134 |
|                  jbird                   |        28 |        28 |        28 |        29 |        29 |        33 |        67 |     33149 |
|                    Δ                     |      -417 |      -429 |      -434 |      -438 |      -449 |      -502 |      -492 |     31015 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        88 |     31015 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2257 |      2195 |      2173 |      2149 |      2081 |      1876 |      1793 |      2134 |
|                  jbird                   |     37975 |     37503 |     37407 |     37215 |     36895 |     32623 |     14388 |     33149 |
|                    Δ                     |     35718 |     35308 |     35234 |     35066 |     34814 |     30747 |     12595 |     31015 |
|              Improvement %               |      1583 |      1609 |      1621 |      1632 |      1673 |      1639 |       702 |     31015 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |      2134 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     33149 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31015 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2134 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33149 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31015 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2134 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33149 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31015 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2134 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33149 |
|                    Δ                     |     -5574 |     -5574 |     -5574 |     -5574 |     -5574 |     -5574 |     -5574 |     31015 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     31015 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2134 |
|                  jbird                   |       138 |       138 |       138 |       138 |       138 |       138 |       138 |     33149 |
|                    Δ                     |      -421 |      -421 |      -421 |      -421 |      -421 |      -421 |      -421 |     31015 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     31015 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12627 |     12632 |     12632 |     12632 |     12640 |     12820 |     12890 |      2134 |
|                  jbird                   |       729 |       729 |       729 |       729 |       729 |       729 |       762 |     33149 |
|                    Δ                     |    -11898 |    -11903 |    -11903 |    -11903 |    -11911 |    -12091 |    -12128 |     31015 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |     31015 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2134 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33149 |
|                    Δ                     |     -5574 |     -5574 |     -5574 |     -5574 |     -5574 |     -5574 |     -5574 |     31015 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     31015 |

<p>
</details>

### Decode (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9000 |      9423 |      9543 |      9839 |     10215 |     11127 |    139000 |     76495 |
|                  jbird                   |      3583 |      3793 |      3875 |      3959 |      4085 |      5375 |    173791 |    132961 |
|                    Δ                     |     -5417 |     -5630 |     -5668 |     -5880 |     -6130 |     -5752 |     34791 |     56466 |
|              Improvement %               |        60 |        60 |        59 |        60 |        60 |        52 |       -25 |     56466 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10584 |     11047 |     11215 |     11543 |     12047 |     13087 |    141208 |     76495 |
|                  jbird                   |      5250 |      5583 |      5667 |      5751 |      6003 |      7543 |     90291 |    132961 |
|                    Δ                     |     -5334 |     -5464 |     -5548 |     -5792 |     -6044 |     -5544 |    -50917 |     56466 |
|              Improvement %               |        50 |        49 |        49 |        50 |        50 |        42 |        36 |     56466 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       111 |       106 |       105 |       102 |        98 |        90 |         7 |     76495 |
|                  jbird                   |       279 |       264 |       258 |       253 |       245 |       186 |         6 |    132961 |
|                    Δ                     |       168 |       158 |       153 |       151 |       147 |        96 |        -1 |     56466 |
|              Improvement %               |       151 |       149 |       146 |       148 |       150 |       107 |       -14 |     56466 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     76495 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |    132961 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     56466 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     56466 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76495 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    132961 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56466 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56466 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76495 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    132961 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56466 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56466 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     76495 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |    132961 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |     56466 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |     56466 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|          Malloc (bytes total) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12480 |     12480 |     12480 |     12480 |     12480 |     12480 |     12480 |     76495 |
|                  jbird                   |      4536 |      4536 |      4536 |      4536 |      4536 |      4536 |      4536 |    132961 |
|                    Δ                     |     -7944 |     -7944 |     -7944 |     -7944 |     -7944 |     -7944 |     -7944 |     56466 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |     56466 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       237 |       237 |       237 |       237 |       237 |       242 |       296 |     76495 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        81 |       136 |    132961 |
|                    Δ                     |      -157 |      -157 |      -157 |      -157 |      -157 |      -161 |      -160 |     56466 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        67 |        54 |     56466 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     76495 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |    132961 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |     56466 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |     56466 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     34125 |     34847 |     35103 |     35935 |     36927 |     40319 |     91500 |     25685 |
|                  jbird                   |      7625 |      7835 |      7875 |      7959 |      8127 |      8543 |     57916 |     89365 |
|                    Δ                     |    -26500 |    -27012 |    -27228 |    -27976 |    -28800 |    -31776 |    -33584 |     63680 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        79 |        37 |     63680 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     35749 |     36511 |     36767 |     37727 |     38591 |     42975 |     86792 |     25685 |
|                  jbird                   |      9207 |      9463 |      9503 |      9631 |      9751 |     10423 |     40792 |     89365 |
|                    Δ                     |    -26542 |    -27048 |    -27264 |    -28096 |    -28840 |    -32552 |    -46000 |     63680 |
|              Improvement %               |        74 |        74 |        74 |        74 |        75 |        76 |        53 |     63680 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        28 |        27 |        25 |        11 |     25685 |
|                  jbird                   |       131 |       128 |       127 |       126 |       123 |       117 |        17 |     89365 |
|                    Δ                     |       102 |        99 |        98 |        98 |        96 |        92 |         6 |     63680 |
|              Improvement %               |       352 |       341 |       338 |       350 |       356 |       368 |        55 |     63680 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     25685 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |     89365 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63680 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25685 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89365 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63680 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25685 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89365 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63680 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25685 |
|                  jbird                   |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     89365 |
|                    Δ                     |      -178 |      -178 |      -178 |      -178 |      -178 |      -178 |      -178 |     63680 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     63680 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     25685 |
|                  jbird                   |       174 |       174 |       174 |       174 |       174 |       174 |       174 |     89365 |
|                    Δ                     |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     63680 |
|              Improvement %               |      -129 |      -129 |      -129 |      -129 |      -129 |      -129 |      -129 |     63680 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1026 |      1026 |      1026 |      1026 |      1026 |      1032 |      1122 |     25685 |
|                  jbird                   |       200 |       200 |       200 |       200 |       200 |       200 |       243 |     89365 |
|                    Δ                     |      -826 |      -826 |      -826 |      -826 |      -826 |      -832 |      -879 |     63680 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        78 |     63680 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25685 |
|                  jbird                   |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     89365 |
|                    Δ                     |      -178 |      -178 |      -178 |      -178 |      -178 |      -178 |      -178 |     63680 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     63680 |

<p>
</details>

### Decode (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11387 |     11633 |     11698 |     11805 |     11870 |     12824 |     12824 |        86 |
|                  jbird                   |      4786 |      4862 |      4903 |      4932 |      4997 |      5100 |      5239 |       204 |
|                    Δ                     |     -6601 |     -6771 |     -6795 |     -6873 |     -6873 |     -7724 |     -7585 |       118 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        60 |        59 |       118 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11376 |     11633 |     11698 |     11796 |     11862 |     12819 |     12819 |        86 |
|                  jbird                   |      4793 |      4862 |      4903 |      4932 |      4997 |      5091 |      5242 |       204 |
|                    Δ                     |     -6583 |     -6771 |     -6795 |     -6864 |     -6865 |     -7728 |     -7577 |       118 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        60 |        59 |       118 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        88 |        86 |        85 |        85 |        84 |        78 |        78 |        86 |
|                  jbird                   |       209 |       206 |       204 |       203 |       200 |       196 |       191 |       204 |
|                    Δ                     |       121 |       120 |       119 |       118 |       116 |       118 |       113 |       118 |
|              Improvement %               |       138 |       140 |       140 |       139 |       138 |       151 |       145 |       118 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        29 |        29 |        29 |        29 |        86 |
|                  jbird                   |        28 |        30 |        30 |        30 |        30 |        30 |        30 |       204 |
|                    Δ                     |        -1 |         1 |         1 |         1 |         1 |         1 |         1 |       118 |
|              Improvement %               |         3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       118 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        86 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       204 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       118 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |       118 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10083 |     10083 |     10083 |     10083 |     10083 |     10083 |     10083 |        86 |
|                  jbird                   |      6725 |      6725 |      6725 |      6725 |      6725 |      6725 |      6725 |       204 |
|                    Δ                     |     -3358 |     -3358 |     -3358 |     -3358 |     -3358 |     -3358 |     -3358 |       118 |
|              Improvement %               |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       118 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       309 |       309 |       309 |       309 |       309 |       313 |       313 |        86 |
|                  jbird                   |       122 |       122 |       122 |       122 |       122 |       125 |       125 |       204 |
|                    Δ                     |      -187 |      -187 |      -187 |      -187 |      -187 |      -188 |      -188 |       118 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        60 |        60 |       118 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        86 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       204 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       118 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |       118 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2974 |      3019 |      3035 |      3068 |      3088 |      3205 |      3258 |       328 |
|                  jbird                   |      1095 |      1129 |      1138 |      1150 |      1178 |      1238 |      1643 |       871 |
|                    Δ                     |     -1879 |     -1890 |     -1897 |     -1918 |     -1910 |     -1967 |     -1615 |       543 |
|              Improvement %               |        63 |        63 |        63 |        63 |        62 |        61 |        50 |       543 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2976 |      3019 |      3037 |      3068 |      3088 |      3197 |      3260 |       328 |
|                  jbird                   |      1097 |      1130 |      1140 |      1150 |      1180 |      1231 |      1611 |       871 |
|                    Δ                     |     -1879 |     -1889 |     -1897 |     -1918 |     -1908 |     -1966 |     -1649 |       543 |
|              Improvement %               |        63 |        63 |        62 |        63 |        62 |        61 |        51 |       543 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       336 |       331 |       330 |       326 |       324 |       312 |       307 |       328 |
|                  jbird                   |       913 |       886 |       880 |       870 |       849 |       808 |       609 |       871 |
|                    Δ                     |       577 |       555 |       550 |       544 |       525 |       496 |       302 |       543 |
|              Improvement %               |       172 |       168 |       167 |       167 |       162 |       159 |        98 |       543 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       328 |
|                  jbird                   |        26 |        27 |        28 |        28 |        28 |        28 |        28 |       871 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |       543 |
|              Improvement %               |         0 |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |       543 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       871 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       543 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       543 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       871 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       543 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       543 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14298 |     14298 |     14298 |     14298 |     14298 |     14298 |     14298 |       328 |
|                  jbird                   |      6940 |      6940 |      6940 |      6940 |      6940 |      6940 |      6940 |       871 |
|                    Δ                     |     -7358 |     -7358 |     -7358 |     -7358 |     -7358 |     -7358 |     -7358 |       543 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       543 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       328 |
|                  jbird                   |      2930 |      2930 |      2930 |      2930 |      2930 |      2930 |      2930 |       871 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -113 |      -113 |       543 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       543 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        77 |        78 |       328 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       871 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -50 |       -51 |       543 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        65 |        65 |       543 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14298 |     14298 |     14298 |     14298 |     14298 |     14298 |     14298 |       328 |
|                  jbird                   |      6940 |      6940 |      6940 |      6940 |      6940 |      6940 |      6940 |       871 |
|                    Δ                     |     -7358 |     -7358 |     -7358 |     -7358 |     -7358 |     -7358 |     -7358 |       543 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       543 |

<p>
</details>

### Decode (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       634 |       647 |       652 |       662 |       687 |       708 |       814 |      1512 |
|                  jbird                   |       138 |       141 |       143 |       145 |       151 |       175 |       265 |      6738 |
|                    Δ                     |      -496 |      -506 |      -509 |      -517 |      -536 |      -533 |      -549 |      5226 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        75 |        67 |      5226 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       636 |       649 |       653 |       663 |       689 |       710 |       805 |      1512 |
|                  jbird                   |       140 |       143 |       145 |       147 |       153 |       177 |       266 |      6738 |
|                    Δ                     |      -496 |      -506 |      -508 |      -516 |      -536 |      -533 |      -539 |      5226 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        75 |        67 |      5226 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1577 |      1546 |      1535 |      1511 |      1456 |      1414 |      1228 |      1512 |
|                  jbird                   |      7231 |      7087 |      7007 |      6879 |      6619 |      5719 |      3777 |      6738 |
|                    Δ                     |      5654 |      5541 |      5472 |      5368 |      5163 |      4305 |      2549 |      5226 |
|              Improvement %               |       359 |       358 |       356 |       355 |       355 |       304 |       208 |      5226 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1512 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      6738 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5226 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5226 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1512 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6738 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5226 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5226 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1512 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6738 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5226 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5226 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      1512 |
|                  jbird                   |       904 |       904 |       904 |       904 |       904 |       904 |       904 |      6738 |
|                    Δ                     |     -3863 |     -3863 |     -3863 |     -3863 |     -3863 |     -3863 |     -3863 |      5226 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      5226 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       629 |       629 |       629 |       629 |       629 |       629 |       629 |      1512 |
|                  jbird                   |       743 |       743 |       743 |       743 |       743 |       743 |       743 |      6738 |
|                    Δ                     |       114 |       114 |       114 |       114 |       114 |       114 |       114 |      5226 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      5226 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     15784 |     15786 |     15786 |     15786 |     15802 |     15852 |     15881 |      1512 |
|                  jbird                   |      3431 |      3432 |      3432 |      3432 |      3432 |      3449 |      3506 |      6738 |
|                    Δ                     |    -12353 |    -12354 |    -12354 |    -12354 |    -12370 |    -12403 |    -12375 |      5226 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        78 |      5226 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      4767 |      1512 |
|                  jbird                   |       904 |       904 |       904 |       904 |       904 |       904 |       904 |      6738 |
|                    Δ                     |     -3863 |     -3863 |     -3863 |     -3863 |     -3863 |     -3863 |     -3863 |      5226 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      5226 |

<p>
</details>

