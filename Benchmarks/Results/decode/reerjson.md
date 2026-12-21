
## Comparing results between 'reerjson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## DecodeBenchmarks

### Decode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1111 |      1186 |      1201 |      1212 |      1231 |      1483 |      1852 |       827 |
|                  jbird                   |      2257 |      2290 |      2302 |      2318 |      2335 |      3183 |      4524 |       429 |
|                    Δ                     |      1146 |      1104 |      1101 |      1106 |      1104 |      1700 |      2672 |      -398 |
|              Improvement %               |      -103 |       -93 |       -92 |       -91 |       -90 |      -115 |      -144 |      -398 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1113 |      1188 |      1203 |      1214 |      1231 |      1486 |      1855 |       827 |
|                  jbird                   |      2258 |      2294 |      2306 |      2320 |      2339 |      3133 |      3296 |       429 |
|                    Δ                     |      1145 |      1106 |      1103 |      1106 |      1108 |      1647 |      1441 |      -398 |
|              Improvement %               |      -103 |       -93 |       -92 |       -91 |       -90 |      -111 |       -78 |      -398 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       900 |       844 |       833 |       825 |       813 |       675 |       540 |       827 |
|                  jbird                   |       443 |       437 |       434 |       431 |       428 |       314 |       221 |       429 |
|                    Δ                     |      -457 |      -407 |      -399 |      -394 |      -385 |      -361 |      -319 |      -398 |
|              Improvement %               |       -51 |       -48 |       -48 |       -48 |       -47 |       -53 |       -59 |      -398 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        26 |        28 |        28 |        28 |        28 |        28 |        28 |       827 |
|                  jbird                   |        27 |        28 |        28 |        28 |        28 |        28 |        28 |       429 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      -398 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |      -398 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       827 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       429 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -398 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -398 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       827 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       429 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -398 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -398 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       827 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       429 |
|                    Δ                     |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      -398 |
|              Improvement %               |      -109 |      -109 |      -109 |      -109 |      -109 |      -109 |      -109 |      -398 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5328 |      5328 |      5328 |      5328 |      5328 |      5328 |      5328 |       827 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       429 |
|                    Δ                     |     -1426 |     -1426 |     -1426 |     -1426 |     -1426 |     -1426 |     -1426 |      -398 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |      -398 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        35 |        35 |        35 |        35 |        35 |        36 |        37 |       827 |
|                  jbird                   |        65 |        65 |        65 |        65 |        65 |        66 |        69 |       429 |
|                    Δ                     |        30 |        30 |        30 |        30 |        30 |        30 |        32 |      -398 |
|              Improvement %               |       -86 |       -86 |       -86 |       -86 |       -86 |       -83 |       -86 |      -398 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       827 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       429 |
|                    Δ                     |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      -398 |
|              Improvement %               |      -109 |      -109 |      -109 |      -109 |      -109 |      -109 |      -109 |      -398 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       279 |       298 |       304 |       309 |       317 |       338 |       467 |      3245 |
|                  jbird                   |       568 |       587 |       593 |       602 |       613 |       649 |       911 |      1664 |
|                    Δ                     |       289 |       289 |       289 |       293 |       296 |       311 |       444 |     -1581 |
|              Improvement %               |      -104 |       -97 |       -95 |       -95 |       -93 |       -92 |       -95 |     -1581 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       281 |       300 |       306 |       312 |       319 |       335 |       469 |      3245 |
|                  jbird                   |       570 |       589 |       595 |       604 |       616 |       648 |       845 |      1664 |
|                    Δ                     |       289 |       289 |       289 |       292 |       297 |       313 |       376 |     -1581 |
|              Improvement %               |      -103 |       -96 |       -94 |       -94 |       -93 |       -93 |       -80 |     -1581 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3584 |      3353 |      3293 |      3237 |      3155 |      2963 |      2143 |      3245 |
|                  jbird                   |      1761 |      1705 |      1686 |      1663 |      1631 |      1543 |      1097 |      1664 |
|                    Δ                     |     -1823 |     -1648 |     -1607 |     -1574 |     -1524 |     -1420 |     -1046 |     -1581 |
|              Improvement %               |       -51 |       -49 |       -49 |       -49 |       -48 |       -48 |       -49 |     -1581 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      3245 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1664 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     -1581 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     -1581 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3245 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1581 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1581 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3245 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1581 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1581 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      3245 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1664 |
|                    Δ                     |      3189 |      3189 |      3189 |      3189 |      3189 |      3189 |      3189 |     -1581 |
|              Improvement %               |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |     -1581 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      3245 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1664 |
|                    Δ                     |      -352 |      -352 |      -352 |      -352 |      -352 |      -352 |      -352 |     -1581 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     -1581 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      8669 |      8675 |      8675 |      8675 |      8692 |      8897 |      9337 |      3245 |
|                  jbird                   |     16265 |     16302 |     16335 |     16368 |     16409 |     17056 |     17214 |      1664 |
|                    Δ                     |      7596 |      7627 |      7660 |      7693 |      7717 |      8159 |      7877 |     -1581 |
|              Improvement %               |       -88 |       -88 |       -88 |       -89 |       -89 |       -92 |       -84 |     -1581 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      3245 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1664 |
|                    Δ                     |      3189 |      3189 |      3189 |      3189 |      3189 |      3189 |      3189 |     -1581 |
|              Improvement %               |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |     -1581 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       557 |       599 |       610 |       624 |       636 |       669 |       791 |      1625 |
|                  jbird                   |      1119 |      1160 |      1169 |      1185 |      1198 |      1267 |      1401 |       849 |
|                    Δ                     |       562 |       561 |       559 |       561 |       562 |       598 |       610 |      -776 |
|              Improvement %               |      -101 |       -94 |       -92 |       -90 |       -88 |       -89 |       -77 |      -776 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       558 |       601 |       612 |       626 |       637 |       667 |       793 |      1625 |
|                  jbird                   |      1121 |      1162 |      1172 |      1187 |      1199 |      1266 |      1403 |       849 |
|                    Δ                     |       563 |       561 |       560 |       561 |       562 |       599 |       610 |      -776 |
|              Improvement %               |      -101 |       -93 |       -92 |       -90 |       -88 |       -90 |       -77 |      -776 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1797 |      1671 |      1639 |      1602 |      1572 |      1496 |      1264 |      1625 |
|                  jbird                   |       893 |       863 |       855 |       845 |       835 |       790 |       714 |       849 |
|                    Δ                     |      -904 |      -808 |      -784 |      -757 |      -737 |      -706 |      -550 |      -776 |
|              Improvement %               |       -50 |       -48 |       -48 |       -47 |       -47 |       -47 |       -44 |      -776 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        26 |        26 |        26 |        26 |        26 |        26 |      1625 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       849 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      -776 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |      -776 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -776 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -776 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5270 |      5270 |      5270 |      5270 |      5270 |      5270 |      5270 |      1625 |
|                  jbird                   |     11628 |     11628 |     11628 |     11628 |     11628 |     11628 |     11628 |       849 |
|                    Δ                     |      6358 |      6358 |      6358 |      6358 |      6358 |      6358 |      6358 |      -776 |
|              Improvement %               |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -776 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2655 |      2655 |      2655 |      2655 |      2655 |      2655 |      2655 |      1625 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       849 |
|                    Δ                     |      -710 |      -710 |      -710 |      -710 |      -710 |      -710 |      -710 |      -776 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |      -776 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        17 |        17 |        17 |        17 |        17 |        18 |        19 |      1625 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       849 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        15 |      -776 |
|              Improvement %               |       -94 |       -94 |       -94 |       -94 |       -94 |       -89 |       -79 |      -776 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5270 |      5270 |      5270 |      5270 |      5270 |      5270 |      5270 |      1625 |
|                  jbird                   |     11628 |     11628 |     11628 |     11628 |     11628 |     11628 |     11628 |       849 |
|                    Δ                     |      6358 |      6358 |      6358 |      6358 |      6358 |      6358 |      6358 |      -776 |
|              Improvement %               |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -776 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5771 |      5902 |      5968 |      6042 |      6111 |      6406 |      6537 |       167 |
|                  jbird                   |     11278 |     11502 |     11583 |     11723 |     11813 |     12399 |     12399 |        87 |
|                    Δ                     |      5507 |      5600 |      5615 |      5681 |      5702 |      5993 |      5862 |       -80 |
|              Improvement %               |       -95 |       -95 |       -94 |       -94 |       -93 |       -94 |       -90 |       -80 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5774 |      5898 |      5968 |      6046 |      6119 |      6406 |      6540 |       167 |
|                  jbird                   |     11286 |     11510 |     11583 |     11731 |     11821 |     12408 |     12408 |        87 |
|                    Δ                     |      5512 |      5612 |      5615 |      5685 |      5702 |      6002 |      5868 |       -80 |
|              Improvement %               |       -95 |       -95 |       -94 |       -94 |       -93 |       -94 |       -90 |       -80 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       173 |       170 |       168 |       166 |       164 |       156 |       153 |       167 |
|                  jbird                   |        89 |        87 |        86 |        85 |        85 |        81 |        81 |        87 |
|                    Δ                     |       -84 |       -83 |       -82 |       -81 |       -79 |       -75 |       -72 |       -80 |
|              Improvement %               |       -49 |       -49 |       -49 |       -49 |       -48 |       -48 |       -47 |       -80 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        38 |        40 |        41 |        41 |        41 |        41 |        41 |       167 |
|                  jbird                   |        40 |        42 |        42 |        42 |        42 |        42 |        42 |        87 |
|                    Δ                     |         2 |         2 |         1 |         1 |         1 |         1 |         1 |       -80 |
|              Improvement %               |        -5 |        -5 |        -2 |        -2 |        -2 |        -2 |        -2 |       -80 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       167 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -80 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -80 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       167 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -80 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       -80 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       167 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        87 |
|                    Δ                     |        63 |        63 |        63 |        63 |        63 |        63 |        63 |       -80 |
|              Improvement %               |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |       -80 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       167 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        87 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       -80 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       -80 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       173 |       173 |       173 |       173 |       173 |       178 |       178 |       167 |
|                  jbird                   |       324 |       325 |       326 |       326 |       326 |       331 |       331 |        87 |
|                    Δ                     |       151 |       152 |       153 |       153 |       153 |       153 |       153 |       -80 |
|              Improvement %               |       -87 |       -88 |       -88 |       -88 |       -88 |       -86 |       -86 |       -80 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       167 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        87 |
|                    Δ                     |        63 |        63 |        63 |        63 |        63 |        63 |        63 |       -80 |
|              Improvement %               |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |       -80 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        71 |        75 |        77 |        78 |        80 |        98 |       195 |     12354 |
|                  jbird                   |       143 |       148 |       150 |       152 |       154 |       170 |       196 |      6467 |
|                    Δ                     |        72 |        73 |        73 |        74 |        74 |        72 |         1 |     -5887 |
|              Improvement %               |      -101 |       -97 |       -95 |       -95 |       -92 |       -73 |        -1 |     -5887 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        72 |        77 |        79 |        80 |        82 |        97 |       197 |     12354 |
|                  jbird                   |       145 |       150 |       152 |       154 |       157 |       169 |       193 |      6467 |
|                    Δ                     |        73 |        73 |        73 |        74 |        75 |        72 |        -4 |     -5887 |
|              Improvement %               |      -101 |       -95 |       -92 |       -92 |       -91 |       -74 |         2 |     -5887 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     14159 |     13343 |     12943 |     12799 |     12575 |     10223 |      5127 |     12354 |
|                  jbird                   |      6977 |      6755 |      6679 |      6595 |      6487 |      5895 |      5093 |      6467 |
|                    Δ                     |     -7182 |     -6588 |     -6264 |     -6204 |     -6088 |     -4328 |       -34 |     -5887 |
|              Improvement %               |       -51 |       -49 |       -48 |       -48 |       -48 |       -42 |        -1 |     -5887 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        24 |        25 |        25 |        25 |        25 |        25 |     12354 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      6467 |
|                    Δ                     |         0 |         1 |         0 |         0 |         0 |         0 |         0 |     -5887 |
|              Improvement %               |         0 |        -4 |         0 |         0 |         0 |         0 |         0 |     -5887 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12354 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5887 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5887 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12354 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5887 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5887 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       665 |       665 |       665 |       665 |       665 |       665 |       665 |     12354 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6467 |
|                    Δ                     |       807 |       807 |       807 |       807 |       807 |       807 |       807 |     -5887 |
|              Improvement %               |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |     -5887 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       324 |       324 |       324 |       324 |       324 |       324 |       324 |     12354 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6467 |
|                    Δ                     |       -83 |       -83 |       -83 |       -83 |       -83 |       -83 |       -83 |     -5887 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        26 |     -5887 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2168 |      2169 |      2169 |      2171 |      2173 |      2228 |      2344 |     12354 |
|                  jbird                   |      4108 |      4110 |      4153 |      4153 |      4153 |      4293 |      4373 |      6467 |
|                    Δ                     |      1940 |      1941 |      1984 |      1982 |      1980 |      2065 |      2029 |     -5887 |
|              Improvement %               |       -89 |       -89 |       -91 |       -91 |       -91 |       -93 |       -87 |     -5887 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       665 |       665 |       665 |       665 |       665 |       665 |       665 |     12354 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6467 |
|                    Δ                     |       807 |       807 |       807 |       807 |       807 |       807 |       807 |     -5887 |
|              Improvement %               |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |      -121 |     -5887 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        37 |        40 |        41 |        41 |        41 |        55 |       134 |     22612 |
|                  jbird                   |        87 |        94 |        99 |       102 |       106 |       120 |       225 |      9713 |
|                    Δ                     |        50 |        54 |        58 |        61 |        65 |        65 |        91 |    -12899 |
|              Improvement %               |      -135 |      -135 |      -141 |      -149 |      -159 |      -118 |       -68 |    -12899 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        39 |        42 |        42 |        42 |        43 |        57 |       136 |     22612 |
|                  jbird                   |        88 |        96 |       101 |       104 |       108 |       121 |       189 |      9713 |
|                    Δ                     |        49 |        54 |        59 |        62 |        65 |        64 |        53 |    -12899 |
|              Improvement %               |      -126 |      -129 |      -140 |      -148 |      -151 |      -112 |       -39 |    -12899 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        27 |        25 |        25 |        25 |        25 |        18 |         7 |     22612 |
|                  jbird                   |        12 |        11 |        10 |        10 |         9 |         8 |         4 |      9713 |
|                    Δ                     |       -15 |       -14 |       -15 |       -15 |       -16 |       -10 |        -3 |    -12899 |
|              Improvement %               |       -56 |       -56 |       -60 |       -60 |       -64 |       -56 |       -43 |    -12899 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     22612 |
|                  jbird                   |        24 |        25 |        25 |        26 |        26 |        26 |        26 |      9713 |
|                    Δ                     |         0 |         1 |         1 |         2 |         2 |         2 |         2 |    -12899 |
|              Improvement %               |         0 |        -4 |        -4 |        -8 |        -8 |        -8 |        -8 |    -12899 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9713 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12899 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12899 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9713 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12899 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12899 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     22612 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9713 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |    -12899 |
|              Improvement %               |      -250 |      -250 |      -250 |      -250 |      -250 |      -250 |      -250 |    -12899 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       455 |       455 |       455 |       455 |       455 |       455 |       455 |     22612 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      9713 |
|                    Δ                     |       652 |       652 |       652 |       652 |       652 |       652 |       652 |    -12899 |
|              Improvement %               |      -143 |      -143 |      -143 |      -143 |      -143 |      -143 |      -143 |    -12899 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1510 |      1510 |      1510 |      1510 |      1510 |      1516 |      1608 |     22612 |
|                  jbird                   |      2708 |      2710 |      2710 |      2710 |      2710 |      2726 |      2986 |      9713 |
|                    Δ                     |      1198 |      1200 |      1200 |      1200 |      1200 |      1210 |      1378 |    -12899 |
|              Improvement %               |       -79 |       -79 |       -79 |       -79 |       -79 |       -80 |       -86 |    -12899 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     22612 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9713 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |    -12899 |
|              Improvement %               |      -250 |      -250 |      -250 |      -250 |      -250 |      -250 |      -250 |    -12899 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3743 |      3903 |      3983 |      4092 |      4243 |      4387 |      4445 |       249 |
|                  jbird                   |      8107 |      8430 |      8520 |      8585 |      8700 |      8864 |      9329 |       118 |
|                    Δ                     |      4364 |      4527 |      4537 |      4493 |      4457 |      4477 |      4884 |      -131 |
|              Improvement %               |      -117 |      -116 |      -114 |      -110 |      -105 |      -102 |      -110 |      -131 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3751 |      3903 |      3985 |      4094 |      4248 |      4350 |      4350 |       249 |
|                  jbird                   |      8110 |      8438 |      8520 |      8585 |      8692 |      8856 |      9337 |       118 |
|                    Δ                     |      4359 |      4535 |      4535 |      4491 |      4444 |      4506 |      4987 |      -131 |
|              Improvement %               |      -116 |      -116 |      -114 |      -110 |      -105 |      -104 |      -115 |      -131 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       267 |       256 |       251 |       245 |       236 |       228 |       225 |       249 |
|                  jbird                   |       123 |       119 |       117 |       116 |       115 |       113 |       107 |       118 |
|                    Δ                     |      -144 |      -137 |      -134 |      -129 |      -121 |      -115 |      -118 |      -131 |
|              Improvement %               |       -54 |       -54 |       -53 |       -53 |       -51 |       -50 |       -52 |      -131 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        33 |        33 |        34 |        34 |        34 |        34 |        34 |       249 |
|                  jbird                   |        34 |        36 |        36 |        36 |        36 |        36 |        36 |       118 |
|                    Δ                     |         1 |         3 |         2 |         2 |         2 |         2 |         2 |      -131 |
|              Improvement %               |        -3 |        -9 |        -6 |        -6 |        -6 |        -6 |        -6 |      -131 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       249 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -131 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       249 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -131 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       249 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       118 |
|                    Δ                     |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      -131 |
|              Improvement %               |      -107 |      -107 |      -107 |      -107 |      -107 |      -107 |      -107 |      -131 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       249 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       118 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -131 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       135 |       135 |       135 |       135 |       135 |       139 |       140 |       249 |
|                  jbird                   |       267 |       267 |       267 |       267 |       267 |       270 |       272 |       118 |
|                    Δ                     |       132 |       132 |       132 |       132 |       132 |       131 |       132 |      -131 |
|              Improvement %               |       -98 |       -98 |       -98 |       -98 |       -98 |       -94 |       -94 |      -131 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       249 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       118 |
|                    Δ                     |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      -131 |
|              Improvement %               |      -107 |      -107 |      -107 |      -107 |      -107 |      -107 |      -107 |      -131 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        35 |        37 |        38 |        38 |        41 |        50 |       100 |     23898 |
|                  jbird                   |        68 |        71 |        72 |        73 |        74 |        81 |       113 |     13161 |
|                    Δ                     |        33 |        34 |        34 |        35 |        33 |        31 |        13 |    -10737 |
|              Improvement %               |       -94 |       -92 |       -89 |       -92 |       -80 |       -62 |       -13 |    -10737 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        36 |        39 |        39 |        40 |        43 |        52 |        94 |     23898 |
|                  jbird                   |        70 |        73 |        74 |        75 |        76 |        83 |       116 |     13161 |
|                    Δ                     |        34 |        34 |        35 |        35 |        33 |        31 |        22 |    -10737 |
|              Improvement %               |       -94 |       -87 |       -90 |       -88 |       -77 |       -60 |       -23 |    -10737 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        29 |        27 |        27 |        26 |        24 |        20 |        10 |     23898 |
|                  jbird                   |        15 |        14 |        14 |        14 |        14 |        12 |         9 |     13161 |
|                    Δ                     |       -14 |       -13 |       -13 |       -12 |       -10 |        -8 |        -1 |    -10737 |
|              Improvement %               |       -48 |       -48 |       -48 |       -46 |       -42 |       -40 |       -10 |    -10737 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     23898 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     13161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10737 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10737 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23898 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10737 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10737 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23898 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10737 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10737 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     23898 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13161 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |    -10737 |
|              Improvement %               |      -333 |      -333 |      -333 |      -333 |      -333 |      -333 |      -333 |    -10737 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       323 |       323 |       323 |       323 |       323 |       323 |       323 |     23898 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     13161 |
|                    Δ                     |       253 |       253 |       253 |       253 |       253 |       253 |       253 |    -10737 |
|              Improvement %               |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |    -10737 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1261 |      1262 |      1262 |      1262 |      1262 |      1268 |      1357 |     23898 |
|                  jbird                   |      1993 |      1994 |      1994 |      1994 |      1994 |      2001 |      2218 |     13161 |
|                    Δ                     |       732 |       732 |       732 |       732 |       732 |       733 |       861 |    -10737 |
|              Improvement %               |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -63 |    -10737 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     23898 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13161 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |    -10737 |
|              Improvement %               |      -333 |      -333 |      -333 |      -333 |      -333 |      -333 |      -333 |    -10737 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        22 |        24 |        24 |        24 |        24 |        32 |        72 |     36578 |
|                  jbird                   |        44 |        48 |        49 |        50 |        53 |        59 |       105 |     18837 |
|                    Δ                     |        22 |        24 |        25 |        26 |        29 |        27 |        33 |    -17741 |
|              Improvement %               |      -100 |      -100 |      -104 |      -108 |      -121 |       -84 |       -46 |    -17741 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        25 |        26 |        26 |        26 |        35 |        78 |     36578 |
|                  jbird                   |        46 |        50 |        51 |        52 |        55 |        61 |       109 |     18837 |
|                    Δ                     |        22 |        25 |        25 |        26 |        29 |        26 |        31 |    -17741 |
|              Improvement %               |       -92 |      -100 |       -96 |      -100 |      -112 |       -74 |       -40 |    -17741 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        46 |        42 |        42 |        42 |        42 |        31 |        14 |     36578 |
|                  jbird                   |        23 |        21 |        21 |        20 |        19 |        17 |        10 |     18837 |
|                    Δ                     |       -23 |       -21 |       -21 |       -22 |       -23 |       -14 |        -4 |    -17741 |
|              Improvement %               |       -50 |       -50 |       -50 |       -52 |       -55 |       -45 |       -29 |    -17741 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     36578 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     18837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17741 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17741 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17741 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     36578 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18837 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -17741 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |    -17741 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       210 |       210 |       210 |       210 |       210 |       210 |       210 |     36578 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     18837 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |    -17741 |
|              Improvement %               |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |    -17741 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       761 |       761 |       761 |       761 |       761 |       766 |       810 |     36578 |
|                  jbird                   |      1302 |      1303 |      1303 |      1303 |      1304 |      1309 |      1412 |     18837 |
|                    Δ                     |       541 |       542 |       542 |       542 |       543 |       543 |       602 |    -17741 |
|              Improvement %               |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |       -74 |    -17741 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     36578 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18837 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -17741 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |    -17741 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     14291 |     14711 |     15423 |     15583 |     15839 |     18223 |     52833 |     52274 |
|                  jbird                   |      7708 |      8423 |      8543 |      8671 |      8879 |      9295 |     42458 |     83075 |
|                    Δ                     |     -6583 |     -6288 |     -6880 |     -6912 |     -6960 |     -8928 |    -10375 |     30801 |
|              Improvement %               |        46 |        43 |        45 |        44 |        44 |        49 |        20 |     30801 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        16 |        17 |        17 |        18 |        18 |        22 |        47 |     52274 |
|                  jbird                   |         9 |        10 |        10 |        11 |        11 |        11 |        44 |     83075 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |       -11 |        -3 |     30801 |
|              Improvement %               |        44 |        41 |        41 |        39 |        39 |        50 |         6 |     30801 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        70 |        68 |        65 |        64 |        63 |        55 |        19 |     52274 |
|                  jbird                   |       130 |       119 |       117 |       115 |       113 |       108 |        24 |     83075 |
|                    Δ                     |        60 |        51 |        52 |        51 |        50 |        53 |         5 |     30801 |
|              Improvement %               |        86 |        75 |        80 |        80 |        79 |        96 |        26 |     30801 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     52274 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     83075 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30801 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30801 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     52274 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     83075 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30801 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30801 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     52274 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     83075 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30801 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30801 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     52274 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     83075 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     30801 |
|              Improvement %               |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |     30801 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       261 |       261 |       261 |       261 |       261 |       261 |       261 |     52274 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     83075 |
|                    Δ                     |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |     30801 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |     30801 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       372 |       372 |       372 |       372 |       372 |       376 |       438 |     52274 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       218 |       247 |     83075 |
|                    Δ                     |      -159 |      -159 |      -159 |      -159 |      -159 |      -158 |      -191 |     30801 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        42 |        44 |     30801 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     52274 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     83075 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     30801 |
|              Improvement %               |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |     30801 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       888 |       943 |       962 |       982 |      1010 |      1164 |      1409 |      1029 |
|                  jbird                   |      1557 |      1651 |      1681 |      1703 |      1720 |      1788 |      1877 |       595 |
|                    Δ                     |       669 |       708 |       719 |       721 |       710 |       624 |       468 |      -434 |
|              Improvement %               |       -75 |       -75 |       -75 |       -73 |       -70 |       -54 |       -33 |      -434 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       890 |       945 |       964 |       983 |      1012 |      1151 |      1381 |      1029 |
|                  jbird                   |      1559 |      1652 |      1682 |      1704 |      1720 |      1788 |      1882 |       595 |
|                    Δ                     |       669 |       707 |       718 |       721 |       708 |       637 |       501 |      -434 |
|              Improvement %               |       -75 |       -75 |       -74 |       -73 |       -70 |       -55 |       -36 |      -434 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1126 |      1061 |      1040 |      1019 |       991 |       859 |       710 |      1029 |
|                  jbird                   |       642 |       606 |       595 |       588 |       582 |       559 |       533 |       595 |
|                    Δ                     |      -484 |      -455 |      -445 |      -431 |      -409 |      -300 |      -177 |      -434 |
|              Improvement %               |       -43 |       -43 |       -43 |       -42 |       -41 |       -35 |       -25 |      -434 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        26 |        27 |        27 |        27 |        27 |        27 |      1029 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       595 |
|                    Δ                     |         2 |         1 |         0 |         0 |         0 |         0 |         0 |      -434 |
|              Improvement %               |        -8 |        -4 |         0 |         0 |         0 |         0 |         0 |      -434 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       595 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -434 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -434 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       595 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -434 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -434 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3995 |      3995 |      3995 |      3995 |      3995 |      3995 |      3995 |      1029 |
|                  jbird                   |     11664 |     11664 |     11664 |     11664 |     11664 |     11664 |     11664 |       595 |
|                    Δ                     |      7669 |      7669 |      7669 |      7669 |      7669 |      7669 |      7669 |      -434 |
|              Improvement %               |      -192 |      -192 |      -192 |      -192 |      -192 |      -192 |      -192 |      -434 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1877 |      1877 |      1877 |      1877 |      1877 |      1877 |      1877 |      1029 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       595 |
|                    Δ                     |       435 |       435 |       435 |       435 |       435 |       435 |       435 |      -434 |
|              Improvement %               |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |      -434 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        23 |        23 |        23 |        23 |        23 |        24 |        24 |      1029 |
|                  jbird                   |        42 |        42 |        42 |        43 |        43 |        44 |        44 |       595 |
|                    Δ                     |        19 |        19 |        19 |        20 |        20 |        20 |        20 |      -434 |
|              Improvement %               |       -83 |       -83 |       -83 |       -87 |       -87 |       -83 |       -83 |      -434 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3995 |      3995 |      3995 |      3995 |      3995 |      3995 |      3995 |      1029 |
|                  jbird                   |     11664 |     11664 |     11664 |     11664 |     11664 |     11664 |     11664 |       595 |
|                    Δ                     |      7669 |      7669 |      7669 |      7669 |      7669 |      7669 |      7669 |      -434 |
|              Improvement %               |      -192 |      -192 |      -192 |      -192 |      -192 |      -192 |      -192 |      -434 |

<p>
</details>

