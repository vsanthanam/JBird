
## Comparing results between 'reerjson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## EncodeBenchmarks

### Encode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       618 |       656 |       668 |       677 |       688 |      1033 |      1372 |      1474 |
|                  jbird                   |      2016 |      2171 |      2195 |      2226 |      2247 |      2847 |      7550 |       450 |
|                    Δ                     |      1398 |      1515 |      1527 |      1549 |      1559 |      1814 |      6178 |     -1024 |
|              Improvement %               |      -226 |      -231 |      -229 |      -229 |      -227 |      -176 |      -450 |     -1024 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       620 |       657 |       670 |       679 |       690 |      1035 |      1379 |      1474 |
|                  jbird                   |      2018 |      2173 |      2200 |      2228 |      2253 |      2769 |      3151 |       450 |
|                    Δ                     |      1398 |      1516 |      1530 |      1549 |      1563 |      1734 |      1772 |     -1024 |
|              Improvement %               |      -225 |      -231 |      -228 |      -228 |      -227 |      -168 |      -128 |     -1024 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1618 |      1526 |      1497 |      1477 |      1454 |       969 |       729 |      1474 |
|                  jbird                   |       496 |       461 |       456 |       450 |       445 |       351 |       132 |       450 |
|                    Δ                     |     -1122 |     -1065 |     -1041 |     -1027 |     -1009 |      -618 |      -597 |     -1024 |
|              Improvement %               |       -69 |       -70 |       -70 |       -70 |       -69 |       -64 |       -82 |     -1024 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        17 |        18 |        18 |        18 |        18 |        18 |        18 |      1474 |
|                  jbird                   |        21 |        22 |        22 |        22 |        22 |        22 |        22 |       450 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     -1024 |
|              Improvement %               |       -24 |       -22 |       -22 |       -22 |       -22 |       -22 |       -22 |     -1024 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1474 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       450 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1024 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1024 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1474 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       450 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1024 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1024 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3179 |      3179 |      3179 |      3179 |      3179 |      3179 |      3179 |      1474 |
|                  jbird                   |     12709 |     12711 |     12711 |     12712 |     12712 |     12712 |     12712 |       450 |
|                    Δ                     |      9530 |      9532 |      9532 |      9533 |      9533 |      9533 |      9533 |     -1024 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |     -1024 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2197 |      2197 |      2197 |      2197 |      2197 |      2197 |      2197 |      1474 |
|                  jbird                   |      5165 |      5165 |      6197 |      6213 |      6213 |      6213 |      6213 |       450 |
|                    Δ                     |      2968 |      2968 |      4000 |      4016 |      4016 |      4016 |      4016 |     -1024 |
|              Improvement %               |      -135 |      -135 |      -182 |      -183 |      -183 |      -183 |      -183 |     -1024 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        20 |        20 |        20 |        20 |        20 |        21 |        22 |      1474 |
|                  jbird                   |        55 |        55 |        55 |        55 |        55 |        56 |        57 |       450 |
|                    Δ                     |        35 |        35 |        35 |        35 |        35 |        35 |        35 |     -1024 |
|              Improvement %               |      -175 |      -175 |      -175 |      -175 |      -175 |      -167 |      -159 |     -1024 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3179 |      3179 |      3179 |      3179 |      3179 |      3179 |      3179 |      1474 |
|                  jbird                   |     12709 |     12711 |     12711 |     12712 |     12712 |     12712 |     12712 |       450 |
|                    Δ                     |      9530 |      9532 |      9532 |      9533 |      9533 |      9533 |      9533 |     -1024 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |     -1024 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       154 |       167 |       172 |       178 |       186 |       203 |      5739 |      5612 |
|                  jbird                   |       537 |       554 |       565 |       574 |       581 |       602 |      5669 |      1747 |
|                    Δ                     |       383 |       387 |       393 |       396 |       395 |       399 |       -70 |     -3865 |
|              Improvement %               |      -249 |      -232 |      -228 |      -222 |      -212 |      -197 |         1 |     -3865 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       156 |       169 |       174 |       179 |       187 |       203 |       298 |      5612 |
|                  jbird                   |       539 |       556 |       567 |       577 |       583 |       600 |       684 |      1747 |
|                    Δ                     |       383 |       387 |       393 |       398 |       396 |       397 |       386 |     -3865 |
|              Improvement %               |      -246 |      -229 |      -226 |      -222 |      -212 |      -196 |      -130 |     -3865 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      6490 |      5987 |      5815 |      5639 |      5387 |      4927 |       174 |      5612 |
|                  jbird                   |      1863 |      1806 |      1770 |      1741 |      1722 |      1663 |       176 |      1747 |
|                    Δ                     |     -4627 |     -4181 |     -4045 |     -3898 |     -3665 |     -3264 |         2 |     -3865 |
|              Improvement %               |       -71 |       -70 |       -70 |       -69 |       -68 |       -66 |         1 |     -3865 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      5612 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1747 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     -3865 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |     -3865 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1747 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3865 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3865 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1747 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3865 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3865 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       801 |       801 |       801 |       801 |       801 |       801 |       801 |      5612 |
|                  jbird                   |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      1747 |
|                    Δ                     |      2403 |      2403 |      2403 |      2403 |      2403 |      2403 |      2403 |     -3865 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |     -3865 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       548 |       548 |       548 |       548 |       548 |       548 |       548 |      5612 |
|                  jbird                   |      1549 |      1549 |      1549 |      1549 |      1549 |      1549 |      1549 |      1747 |
|                    Δ                     |      1001 |      1001 |      1001 |      1001 |      1001 |      1001 |      1001 |     -3865 |
|              Improvement %               |      -183 |      -183 |      -183 |      -183 |      -183 |      -183 |      -183 |     -3865 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      4999 |      5001 |      5001 |      5001 |      5005 |      5382 |      5622 |      5612 |
|                  jbird                   |     13894 |     13902 |     13902 |     13902 |     13918 |     14377 |     14662 |      1747 |
|                    Δ                     |      8895 |      8901 |      8901 |      8901 |      8913 |      8995 |      9040 |     -3865 |
|              Improvement %               |      -178 |      -178 |      -178 |      -178 |      -178 |      -167 |      -161 |     -3865 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       801 |       801 |       801 |       801 |       801 |       801 |       801 |      5612 |
|                  jbird                   |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      1747 |
|                    Δ                     |      2403 |      2403 |      2403 |      2403 |      2403 |      2403 |      2403 |     -3865 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |     -3865 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       311 |       334 |       342 |       354 |       368 |       389 |      6284 |      2852 |
|                  jbird                   |      1018 |      1098 |      1121 |      1150 |      1183 |      1245 |      6470 |       881 |
|                    Δ                     |       707 |       764 |       779 |       796 |       815 |       856 |       186 |     -1971 |
|              Improvement %               |      -227 |      -229 |      -228 |      -225 |      -221 |      -220 |        -3 |     -1971 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       313 |       336 |       344 |       355 |       369 |       390 |       516 |      2852 |
|                  jbird                   |      1020 |      1100 |      1123 |      1152 |      1185 |      1246 |      1268 |       881 |
|                    Δ                     |       707 |       764 |       779 |       797 |       816 |       856 |       752 |     -1971 |
|              Improvement %               |      -226 |      -227 |      -226 |      -225 |      -221 |      -219 |      -146 |     -1971 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3215 |      2993 |      2927 |      2829 |      2715 |      2575 |       159 |      2852 |
|                  jbird                   |       982 |       911 |       892 |       870 |       846 |       803 |       155 |       881 |
|                    Δ                     |     -2233 |     -2082 |     -2035 |     -1959 |     -1869 |     -1772 |        -4 |     -1971 |
|              Improvement %               |       -69 |       -70 |       -70 |       -69 |       -69 |       -69 |        -3 |     -1971 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      2852 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       881 |
|                    Δ                     |         1 |         2 |         2 |         2 |         2 |         2 |         2 |     -1971 |
|              Improvement %               |        -7 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |     -1971 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1971 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1971 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1971 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1971 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1594 |      1594 |      1594 |      1594 |      1594 |      1594 |      1594 |      2852 |
|                  jbird                   |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       881 |
|                    Δ                     |      4777 |      4780 |      4780 |      4780 |      4780 |      4780 |      4780 |     -1971 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |     -1971 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1097 |      1097 |      1097 |      1097 |      1097 |      1097 |      1097 |      2852 |
|                  jbird                   |      2574 |      2574 |      3082 |      3098 |      3098 |      3098 |      3098 |       881 |
|                    Δ                     |      1477 |      1477 |      1985 |      2001 |      2001 |      2001 |      2001 |     -1971 |
|              Improvement %               |      -135 |      -135 |      -181 |      -182 |      -182 |      -182 |      -182 |     -1971 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        10 |        10 |        10 |        10 |        10 |        11 |        11 |      2852 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        29 |        29 |       881 |
|                    Δ                     |        18 |        18 |        18 |        18 |        18 |        18 |        18 |     -1971 |
|              Improvement %               |      -180 |      -180 |      -180 |      -180 |      -180 |      -164 |      -164 |     -1971 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1594 |      1594 |      1594 |      1594 |      1594 |      1594 |      1594 |      2852 |
|                  jbird                   |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       881 |
|                    Δ                     |      4777 |      4780 |      4780 |      4780 |      4780 |      4780 |      4780 |     -1971 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |     -1971 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3361 |      3551 |      3613 |      3666 |      3725 |      3899 |      4106 |       276 |
|                  jbird                   |     10420 |     10617 |     10699 |     10797 |     10854 |     11156 |     11156 |        94 |
|                    Δ                     |      7059 |      7066 |      7086 |      7131 |      7129 |      7257 |      7050 |      -182 |
|              Improvement %               |      -210 |      -199 |      -196 |      -195 |      -191 |      -186 |      -172 |      -182 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3363 |      3553 |      3613 |      3668 |      3727 |      3893 |      4109 |       276 |
|                  jbird                   |     10420 |     10617 |     10699 |     10789 |     10854 |     11157 |     11157 |        94 |
|                    Δ                     |      7057 |      7064 |      7086 |      7121 |      7127 |      7264 |      7048 |      -182 |
|              Improvement %               |      -210 |      -199 |      -196 |      -194 |      -191 |      -187 |      -172 |      -182 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       298 |       281 |       277 |       273 |       269 |       256 |       244 |       276 |
|                  jbird                   |        96 |        94 |        93 |        93 |        92 |        90 |        90 |        94 |
|                    Δ                     |      -202 |      -187 |      -184 |      -180 |      -177 |      -166 |      -154 |      -182 |
|              Improvement %               |       -68 |       -67 |       -66 |       -66 |       -66 |       -65 |       -63 |      -182 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        36 |       321 |       321 |       321 |       321 |       321 |       321 |       276 |
|                  jbird                   |        46 |        50 |        50 |        50 |        50 |        50 |        50 |        94 |
|                    Δ                     |        10 |      -271 |      -271 |      -271 |      -271 |      -271 |      -271 |      -182 |
|              Improvement %               |       -28 |        84 |        84 |        84 |        84 |        84 |        84 |      -182 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       276 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -182 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -182 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       276 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -182 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -182 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       276 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        94 |
|                    Δ                     |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      -182 |
|              Improvement %               |      -294 |      -294 |      -294 |      -294 |      -294 |      -294 |      -294 |      -182 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       276 |
|                  jbird                   |        30 |        30 |        30 |        32 |        32 |        32 |        32 |        94 |
|                    Δ                     |        13 |        13 |        13 |        15 |        15 |        15 |        15 |      -182 |
|              Improvement %               |       -76 |       -76 |       -76 |       -88 |       -88 |       -88 |       -88 |      -182 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       102 |       102 |       102 |       102 |       102 |       109 |       110 |       276 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       279 |       279 |        94 |
|                    Δ                     |       175 |       175 |       175 |       175 |       175 |       170 |       169 |      -182 |
|              Improvement %               |      -172 |      -172 |      -172 |      -172 |      -172 |      -156 |      -154 |      -182 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       276 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        94 |
|                    Δ                     |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      -182 |
|              Improvement %               |      -294 |      -294 |      -294 |      -294 |      -294 |      -294 |      -294 |      -182 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        40 |        44 |        45 |        47 |        49 |        61 |        83 |     20347 |
|                  jbird                   |       126 |       133 |       136 |       140 |       143 |       161 |       182 |      7107 |
|                    Δ                     |        86 |        89 |        91 |        93 |        94 |       100 |        99 |    -13240 |
|              Improvement %               |      -215 |      -202 |      -202 |      -198 |      -192 |      -164 |      -119 |    -13240 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        42 |        46 |        47 |        48 |        51 |        62 |        77 |     20347 |
|                  jbird                   |       128 |       135 |       138 |       142 |       145 |       158 |       173 |      7107 |
|                    Δ                     |        86 |        89 |        91 |        94 |        94 |        96 |        96 |    -13240 |
|              Improvement %               |      -205 |      -193 |      -194 |      -196 |      -184 |      -155 |      -125 |    -13240 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     25026 |     22879 |     22191 |     21455 |     20479 |     16543 |     12030 |     20347 |
|                  jbird                   |      7910 |      7523 |      7335 |      7139 |      7015 |      6203 |      5491 |      7107 |
|                    Δ                     |    -17116 |    -15356 |    -14856 |    -14316 |    -13464 |    -10340 |     -6539 |    -13240 |
|              Improvement %               |       -68 |       -67 |       -67 |       -67 |       -66 |       -63 |       -54 |    -13240 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     20347 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      7107 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13240 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13240 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20347 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7107 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13240 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13240 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20347 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7107 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13240 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13240 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       204 |       204 |       204 |       204 |       204 |       204 |       204 |     20347 |
|                  jbird                   |       819 |       819 |       819 |       820 |       820 |       820 |       820 |      7107 |
|                    Δ                     |       615 |       615 |       615 |       616 |       616 |       616 |       616 |    -13240 |
|              Improvement %               |      -301 |      -301 |      -301 |      -302 |      -302 |      -302 |      -302 |    -13240 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     20347 |
|                  jbird                   |       370 |       370 |       370 |       386 |       386 |       386 |       386 |      7107 |
|                    Δ                     |       235 |       235 |       235 |       251 |       251 |       251 |       251 |    -13240 |
|              Improvement %               |      -174 |      -174 |      -174 |      -186 |      -186 |      -186 |      -186 |    -13240 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1259 |      1260 |      1260 |      1260 |      1260 |      1357 |      1414 |     20347 |
|                  jbird                   |      3488 |      3490 |      3492 |      3492 |      3492 |      3609 |      3695 |      7107 |
|                    Δ                     |      2229 |      2230 |      2232 |      2232 |      2232 |      2252 |      2281 |    -13240 |
|              Improvement %               |      -177 |      -177 |      -177 |      -177 |      -177 |      -166 |      -161 |    -13240 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       204 |       204 |       204 |       204 |       204 |       204 |       204 |     20347 |
|                  jbird                   |       819 |       819 |       819 |       820 |       820 |       820 |       820 |      7107 |
|                    Δ                     |       615 |       615 |       615 |       616 |       616 |       616 |       616 |    -13240 |
|              Improvement %               |      -301 |      -301 |      -301 |      -302 |      -302 |      -302 |      -302 |    -13240 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        22 |        24 |        24 |        24 |        24 |        36 |        60 |     36238 |
|                  jbird                   |        94 |       101 |       105 |       109 |       113 |       127 |       149 |      9168 |
|                    Δ                     |        72 |        77 |        81 |        85 |        89 |        91 |        89 |    -27070 |
|              Improvement %               |      -327 |      -321 |      -338 |      -354 |      -371 |      -253 |      -148 |    -27070 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        26 |        26 |        26 |        26 |        38 |        59 |     36238 |
|                  jbird                   |        96 |       103 |       107 |       111 |       115 |       125 |       146 |      9168 |
|                    Δ                     |        72 |        77 |        81 |        85 |        89 |        87 |        87 |    -27070 |
|              Improvement %               |      -300 |      -296 |      -312 |      -327 |      -342 |      -229 |      -147 |    -27070 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     44861 |     42047 |     41983 |     41823 |     40895 |     27567 |     16540 |     36238 |
|                  jbird                   |     10648 |      9919 |      9535 |      9159 |      8879 |      7887 |      6719 |      9168 |
|                    Δ                     |    -34213 |    -32128 |    -32448 |    -32664 |    -32016 |    -19680 |     -9821 |    -27070 |
|              Improvement %               |       -76 |       -76 |       -77 |       -78 |       -78 |       -71 |       -59 |    -27070 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     36238 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9168 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -27070 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -27070 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36238 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -27070 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -27070 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36238 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -27070 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -27070 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     36238 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9168 |
|                    Δ                     |        13 |        13 |        13 |        13 |        13 |        13 |        13 |    -27070 |
|              Improvement %               |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |    -27070 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       330 |       330 |       330 |       330 |       330 |       330 |       330 |     36238 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      9168 |
|                    Δ                     |        57 |        57 |        57 |        57 |        57 |        57 |        57 |    -27070 |
|              Improvement %               |       -17 |       -17 |       -17 |       -17 |       -17 |       -17 |       -17 |    -27070 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       819 |       820 |       820 |       820 |       820 |       825 |       845 |     36238 |
|                  jbird                   |      2630 |      2632 |      2632 |      2632 |      2632 |      2646 |      2751 |      9168 |
|                    Δ                     |      1811 |      1812 |      1812 |      1812 |      1812 |      1821 |      1906 |    -27070 |
|              Improvement %               |      -221 |      -221 |      -221 |      -221 |      -221 |      -221 |      -226 |    -27070 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     36238 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9168 |
|                    Δ                     |        13 |        13 |        13 |        13 |        13 |        13 |        13 |    -27070 |
|              Improvement %               |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |    -27070 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1296 |      1373 |      1383 |      1395 |      1405 |      1561 |      1597 |       721 |
|                  jbird                   |      7539 |      7717 |      7750 |      7795 |      7864 |      8061 |      8195 |       129 |
|                    Δ                     |      6243 |      6344 |      6367 |      6400 |      6459 |      6500 |      6598 |      -592 |
|              Improvement %               |      -482 |      -462 |      -460 |      -459 |      -460 |      -416 |      -413 |      -592 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1298 |      1374 |      1385 |      1396 |      1406 |      1563 |      1589 |       721 |
|                  jbird                   |      7533 |      7713 |      7754 |      7795 |      7860 |      8065 |      8190 |       129 |
|                    Δ                     |      6235 |      6339 |      6369 |      6399 |      6454 |      6502 |      6601 |      -592 |
|              Improvement %               |      -480 |      -461 |      -460 |      -458 |      -459 |      -416 |      -415 |      -592 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       772 |       728 |       723 |       717 |       712 |       641 |       626 |       721 |
|                  jbird                   |       133 |       130 |       129 |       128 |       127 |       124 |       122 |       129 |
|                    Δ                     |      -639 |      -598 |      -594 |      -589 |      -585 |      -517 |      -504 |      -592 |
|              Improvement %               |       -83 |       -82 |       -82 |       -82 |       -82 |       -81 |       -81 |      -592 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        25 |        27 |        27 |        27 |        27 |        27 |        27 |       721 |
|                  jbird                   |        36 |        39 |        39 |        39 |        39 |        39 |        39 |       129 |
|                    Δ                     |        11 |        12 |        12 |        12 |        12 |        12 |        12 |      -592 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |      -592 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       721 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -592 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -592 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       721 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -592 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -592 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       721 |
|                  jbird                   |     59612 |     59612 |     59612 |     59612 |     59612 |     59612 |     59612 |       129 |
|                    Δ                     |     59596 |     59596 |     59596 |     59596 |     59596 |     59596 |     59596 |      -592 |
|              Improvement %               |   -372475 |   -372475 |   -372475 |   -372475 |   -372475 |   -372475 |   -372475 |      -592 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      4192 |      4192 |      4192 |      4192 |      4192 |      4192 |      4192 |       721 |
|                  jbird                   |     16666 |     16666 |     16666 |     16666 |     16666 |     16666 |     16666 |       129 |
|                    Δ                     |     12474 |     12474 |     12474 |     12474 |     12474 |     12474 |     12474 |      -592 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -592 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        38 |        38 |        38 |        38 |        38 |        43 |        44 |       721 |
|                  jbird                   |       225 |       225 |       225 |       226 |       226 |       226 |       227 |       129 |
|                    Δ                     |       187 |       187 |       187 |       188 |       188 |       183 |       183 |      -592 |
|              Improvement %               |      -492 |      -492 |      -492 |      -495 |      -495 |      -426 |      -416 |      -592 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        16 |        16 |        16 |        16 |        16 |        16 |        16 |       721 |
|                  jbird                   |     59612 |     59612 |     59612 |     59612 |     59612 |     59612 |     59612 |       129 |
|                    Δ                     |     59596 |     59596 |     59596 |     59596 |     59596 |     59596 |     59596 |      -592 |
|              Improvement %               |   -372475 |   -372475 |   -372475 |   -372475 |   -372475 |   -372475 |   -372475 |      -592 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        24 |        26 |        27 |        28 |        30 |        40 |        87 |     32618 |
|                  jbird                   |        80 |        84 |        87 |        90 |        93 |       108 |       169 |     10970 |
|                    Δ                     |        56 |        58 |        60 |        62 |        63 |        68 |        82 |    -21648 |
|              Improvement %               |      -233 |      -223 |      -222 |      -221 |      -210 |      -170 |       -94 |    -21648 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        26 |        28 |        29 |        29 |        31 |        42 |        88 |     32618 |
|                  jbird                   |        82 |        86 |        89 |        92 |        95 |       107 |       171 |     10970 |
|                    Δ                     |        56 |        58 |        60 |        63 |        64 |        65 |        83 |    -21648 |
|              Improvement %               |      -215 |      -207 |      -207 |      -217 |      -206 |      -155 |       -94 |    -21648 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        42 |        38 |        37 |        36 |        34 |        25 |        12 |     32618 |
|                  jbird                   |        12 |        12 |        11 |        11 |        11 |         9 |         6 |     10970 |
|                    Δ                     |       -30 |       -26 |       -26 |       -25 |       -23 |       -16 |        -6 |    -21648 |
|              Improvement %               |       -71 |       -68 |       -70 |       -69 |       -68 |       -64 |       -50 |    -21648 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     32618 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     10970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -21648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -21648 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -21648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -21648 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -21648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -21648 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     32618 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10970 |
|                    Δ                     |        14 |        14 |        14 |        14 |        14 |        14 |        14 |    -21648 |
|              Improvement %               |      -700 |      -700 |      -700 |      -700 |      -700 |      -700 |      -700 |    -21648 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       188 |       188 |       188 |       188 |       188 |       188 |       188 |     32618 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10970 |
|                    Δ                     |       215 |       215 |       215 |       215 |       215 |       215 |       215 |    -21648 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |    -21648 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       742 |       742 |       742 |       742 |       742 |       748 |       776 |     32618 |
|                  jbird                   |      1990 |      1991 |      1991 |      1991 |      1991 |      2006 |      2105 |     10970 |
|                    Δ                     |      1248 |      1249 |      1249 |      1249 |      1249 |      1258 |      1329 |    -21648 |
|              Improvement %               |      -168 |      -168 |      -168 |      -168 |      -168 |      -168 |      -171 |    -21648 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     32618 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10970 |
|                    Δ                     |        14 |        14 |        14 |        14 |        14 |        14 |        14 |    -21648 |
|              Improvement %               |      -700 |      -700 |      -700 |      -700 |      -700 |      -700 |      -700 |    -21648 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        23 |        25 |        25 |        25 |        25 |        38 |        94 |     34706 |
|                  jbird                   |        95 |        99 |       101 |       104 |       106 |       126 |       198 |      9490 |
|                    Δ                     |        72 |        74 |        76 |        79 |        81 |        88 |       104 |    -25216 |
|              Improvement %               |      -313 |      -296 |      -304 |      -316 |      -324 |      -232 |      -111 |    -25216 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        25 |        27 |        27 |        27 |        27 |        40 |        88 |     34706 |
|                  jbird                   |        97 |       100 |       102 |       106 |       108 |       121 |       200 |      9490 |
|                    Δ                     |        72 |        73 |        75 |        79 |        81 |        81 |       112 |    -25216 |
|              Improvement %               |      -288 |      -270 |      -278 |      -293 |      -300 |      -202 |      -127 |    -25216 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     43401 |     40479 |     40223 |     39807 |     39295 |     26271 |     10686 |     34706 |
|                  jbird                   |     10531 |     10135 |      9935 |      9615 |      9415 |      7951 |      5053 |      9490 |
|                    Δ                     |    -32870 |    -30344 |    -30288 |    -30192 |    -29880 |    -18320 |     -5633 |    -25216 |
|              Improvement %               |       -76 |       -75 |       -75 |       -76 |       -76 |       -70 |       -53 |    -25216 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        14 |        14 |        15 |        15 |        15 |        15 |        15 |     34706 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9490 |
|                    Δ                     |         0 |         1 |         0 |         0 |         0 |         0 |         0 |    -25216 |
|              Improvement %               |         0 |        -7 |         0 |         0 |         0 |         0 |         0 |    -25216 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     34706 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -25216 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -25216 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     34706 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -25216 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -25216 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     34706 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9490 |
|                    Δ                     |        13 |        13 |        13 |        13 |        13 |        13 |        13 |    -25216 |
|              Improvement %               |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |    -25216 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       108 |       108 |       108 |       108 |       108 |       108 |       108 |     34706 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      9490 |
|                    Δ                     |       105 |       105 |       105 |       105 |       105 |       105 |       105 |    -25216 |
|              Improvement %               |       -97 |       -97 |       -97 |       -97 |       -97 |       -97 |       -97 |    -25216 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       789 |       790 |       790 |       790 |       790 |       890 |       912 |     34706 |
|                  jbird                   |      2397 |      2398 |      2398 |      2398 |      2398 |      2413 |      2469 |      9490 |
|                    Δ                     |      1608 |      1608 |      1608 |      1608 |      1608 |      1523 |      1557 |    -25216 |
|              Improvement %               |      -204 |      -204 |      -204 |      -204 |      -204 |      -171 |      -171 |    -25216 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     34706 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9490 |
|                    Δ                     |        13 |        13 |        13 |        13 |        13 |        13 |        13 |    -25216 |
|              Improvement %               |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |      -650 |    -25216 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3583 |      3875 |      4001 |      4127 |      4375 |      4627 |     36834 |    136322 |
|                  jbird                   |      7083 |      7375 |      7459 |      7795 |      7919 |      8295 |     44084 |     89117 |
|                    Δ                     |      3500 |      3500 |      3458 |      3668 |      3544 |      3668 |      7250 |    -47205 |
|              Improvement %               |       -98 |       -90 |       -86 |       -89 |       -81 |       -79 |       -20 |    -47205 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5124 |      5499 |      5711 |      5835 |      6083 |      6583 |     38708 |    136322 |
|                  jbird                   |      8874 |      9175 |      9335 |      9711 |      9879 |     10423 |     46000 |     89117 |
|                    Δ                     |      3750 |      3676 |      3624 |      3876 |      3796 |      3840 |      7292 |    -47205 |
|              Improvement %               |       -73 |       -67 |       -63 |       -66 |       -62 |       -58 |       -19 |    -47205 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       279 |       258 |       250 |       242 |       229 |       216 |        27 |    136322 |
|                  jbird                   |       141 |       136 |       134 |       128 |       126 |       121 |        23 |     89117 |
|                    Δ                     |      -138 |      -122 |      -116 |      -114 |      -103 |       -95 |        -4 |    -47205 |
|              Improvement %               |       -49 |       -47 |       -46 |       -47 |       -45 |       -44 |       -15 |    -47205 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        14 |        15 |        15 |        15 |        15 |        15 |        15 |    136322 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     89117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -47205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -47205 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    136322 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -47205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -47205 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    136322 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -47205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -47205 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |    136322 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     89117 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |    -47205 |
|              Improvement %               |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |    -47205 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       129 |       129 |       129 |       129 |       129 |       129 |       129 |    136322 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     89117 |
|                    Δ                     |       106 |       106 |       106 |       106 |       106 |       106 |       106 |    -47205 |
|              Improvement %               |       -82 |       -82 |       -82 |       -82 |       -82 |       -82 |       -82 |    -47205 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        97 |        97 |        97 |        97 |        97 |       101 |       129 |    136322 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       221 |     89117 |
|                    Δ                     |        67 |        67 |        67 |        67 |        67 |        63 |        92 |    -47205 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -62 |       -71 |    -47205 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |    136322 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     89117 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |    -47205 |
|              Improvement %               |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |    -47205 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       475 |       497 |       509 |       520 |       533 |       561 |       612 |      1944 |
|                  jbird                   |      1565 |      1614 |      1645 |      1671 |      1692 |      1791 |      1846 |       607 |
|                    Δ                     |      1090 |      1117 |      1136 |      1151 |      1159 |      1230 |      1234 |     -1337 |
|              Improvement %               |      -229 |      -225 |      -223 |      -221 |      -217 |      -219 |      -202 |     -1337 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       477 |       499 |       511 |       522 |       533 |       558 |       615 |      1944 |
|                  jbird                   |      1567 |      1615 |      1647 |      1671 |      1693 |      1785 |      1839 |       607 |
|                    Δ                     |      1090 |      1116 |      1136 |      1149 |      1160 |      1227 |      1224 |     -1337 |
|              Improvement %               |      -229 |      -224 |      -222 |      -220 |      -218 |      -220 |      -199 |     -1337 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2106 |      2011 |      1964 |      1923 |      1877 |      1785 |      1635 |      1944 |
|                  jbird                   |       639 |       620 |       608 |       599 |       591 |       558 |       542 |       607 |
|                    Δ                     |     -1467 |     -1391 |     -1356 |     -1324 |     -1286 |     -1227 |     -1093 |     -1337 |
|              Improvement %               |       -70 |       -69 |       -69 |       -69 |       -69 |       -69 |       -67 |     -1337 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1944 |
|                  jbird                   |        17 |        19 |        19 |        19 |        19 |        19 |        19 |       607 |
|                    Δ                     |         2 |         3 |         3 |         3 |         3 |         3 |         3 |     -1337 |
|              Improvement %               |       -13 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |     -1337 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1944 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       607 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1337 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1337 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1944 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       607 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1337 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1337 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1276 |      1276 |      1276 |      1276 |      1276 |      1276 |      1276 |      1944 |
|                  jbird                   |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       607 |
|                    Δ                     |      6667 |      6668 |      6668 |      6668 |      6668 |      6668 |      6668 |     -1337 |
|              Improvement %               |      -522 |      -523 |      -523 |      -523 |      -523 |      -523 |      -523 |     -1337 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1091 |      1091 |      1091 |      1091 |      1091 |      1091 |      1091 |      1944 |
|                  jbird                   |      3568 |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |       607 |
|                    Δ                     |      2477 |      2494 |      2494 |      2494 |      2494 |      2494 |      2494 |     -1337 |
|              Improvement %               |      -227 |      -229 |      -229 |      -229 |      -229 |      -229 |      -229 |     -1337 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1944 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        39 |        39 |       607 |
|                    Δ                     |        25 |        25 |        25 |        25 |        25 |        25 |        25 |     -1337 |
|              Improvement %               |      -192 |      -192 |      -192 |      -192 |      -192 |      -179 |      -179 |     -1337 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1276 |      1276 |      1276 |      1276 |      1276 |      1276 |      1276 |      1944 |
|                  jbird                   |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       607 |
|                    Δ                     |      6667 |      6668 |      6668 |      6668 |      6668 |      6668 |      6668 |     -1337 |
|              Improvement %               |      -522 |      -523 |      -523 |      -523 |      -523 |      -523 |      -523 |     -1337 |

<p>
</details>

