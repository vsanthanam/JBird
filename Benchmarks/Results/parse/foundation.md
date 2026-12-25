
## Comparing results between 'foundation' and 'jbird'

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
|                foundation                |      2452 |      2587 |      2626 |      2652 |      2675 |      3013 |      3372 |       381 |
|                  jbird                   |       125 |       134 |       135 |       137 |       141 |       171 |      4181 |      7088 |
|                    Δ                     |     -2327 |     -2453 |     -2491 |     -2515 |     -2534 |     -2842 |       809 |      6707 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        94 |       -24 |      6707 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2454 |      2587 |      2626 |      2652 |      2675 |      3023 |      3376 |       381 |
|                  jbird                   |       126 |       136 |       137 |       139 |       143 |       173 |       275 |      7088 |
|                    Δ                     |     -2328 |     -2451 |     -2489 |     -2513 |     -2532 |     -2850 |     -3101 |      6707 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        94 |        92 |      6707 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       387 |       381 |       377 |       374 |       332 |       297 |       381 |
|                  jbird                   |      8019 |      7471 |      7391 |      7287 |      7107 |      5847 |       239 |      7088 |
|                    Δ                     |      7611 |      7084 |      7010 |      6910 |      6733 |      5515 |       -58 |      6707 |
|              Improvement %               |      1865 |      1830 |      1840 |      1833 |      1800 |      1661 |       -20 |      6707 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       198 |       359 |       530 |       627 |       688 |       688 |       381 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7088 |
|                    Δ                     |        -2 |      -166 |      -327 |      -498 |      -595 |      -656 |      -656 |      6707 |
|              Improvement %               |         6 |        84 |        91 |        94 |        95 |        95 |        95 |      6707 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       381 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |      6707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6707 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       381 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |      6707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6707 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14807 |     14807 |     14807 |     14807 |     14807 |     14807 |     14808 |       381 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |    -14108 |    -14108 |    -14108 |    -14108 |    -14108 |    -14108 |    -14109 |      6707 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      6707 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       381 |
|                  jbird                   |       490 |       490 |       490 |       490 |       490 |       490 |       490 |      7088 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -985 |      6707 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        67 |      6707 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     65676 |     65733 |     65765 |     65896 |     65929 |     66159 |     66229 |       381 |
|                  jbird                   |      3020 |      3021 |      3021 |      3021 |      3021 |      3039 |      3255 |      7088 |
|                    Δ                     |    -62656 |    -62712 |    -62744 |    -62875 |    -62908 |    -63120 |    -62974 |      6707 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      6707 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       381 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |       690 |       690 |       690 |       690 |       690 |       690 |       690 |      6707 |
|              Improvement %               |     -7667 |     -7667 |     -7667 |     -7667 |     -7667 |     -7667 |     -7667 |      6707 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2532 |      2652 |      2679 |      2716 |      2759 |      2855 |      2928 |       372 |
|                  jbird                   |       175 |       185 |       190 |       196 |       201 |       220 |      5999 |      5116 |
|                    Δ                     |     -2357 |     -2467 |     -2489 |     -2520 |     -2558 |     -2635 |      3071 |      4744 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        92 |      -105 |      4744 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2534 |      2652 |      2681 |      2718 |      2759 |      2857 |      2935 |       372 |
|                  jbird                   |       176 |       187 |       191 |       198 |       203 |       215 |       256 |      5116 |
|                    Δ                     |     -2358 |     -2465 |     -2490 |     -2520 |     -2556 |     -2642 |     -2679 |      4744 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        92 |        91 |      4744 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       395 |       377 |       373 |       368 |       363 |       350 |       342 |       372 |
|                  jbird                   |      5725 |      5407 |      5275 |      5091 |      4967 |      4547 |       167 |      5116 |
|                    Δ                     |      5330 |      5030 |      4902 |      4723 |      4604 |      4197 |      -175 |      4744 |
|              Improvement %               |      1349 |      1334 |      1314 |      1283 |      1268 |      1199 |       -51 |      4744 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       188 |       353 |       517 |       608 |       674 |       674 |       372 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5116 |
|                    Δ                     |        -2 |      -156 |      -321 |      -485 |      -576 |      -642 |      -642 |      4744 |
|              Improvement %               |         6 |        83 |        91 |        94 |        95 |        95 |        95 |      4744 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       372 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |      4744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4744 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       372 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |      4744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4744 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14807 |     14807 |     14807 |     14807 |     14807 |     14807 |     14808 |       372 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |    -14114 |    -14114 |    -14114 |    -14114 |    -14114 |    -14114 |    -14115 |      4744 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      4744 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       372 |
|                  jbird                   |       488 |       488 |       488 |       488 |       488 |       488 |       488 |      5116 |
|                    Δ                     |      -983 |      -983 |      -983 |      -983 |      -983 |      -983 |      -987 |      4744 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        67 |      4744 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     66693 |     66781 |     66781 |     66912 |     66945 |     67240 |     67254 |       372 |
|                  jbird                   |      3370 |      3371 |      3371 |      3373 |      3373 |      3389 |      3502 |      5116 |
|                    Δ                     |    -63323 |    -63410 |    -63410 |    -63539 |    -63572 |    -63851 |    -63752 |      4744 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      4744 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       372 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |       684 |       684 |       684 |       684 |       684 |       684 |       684 |      4744 |
|              Improvement %               |     -7600 |     -7600 |     -7600 |     -7600 |     -7600 |     -7600 |     -7600 |      4744 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       605 |       650 |       662 |       673 |       683 |       705 |       730 |      1505 |
|                  jbird                   |        73 |        79 |        82 |        84 |        86 |        94 |      6777 |     11706 |
|                    Δ                     |      -532 |      -571 |      -580 |      -589 |      -597 |      -611 |      6047 |     10201 |
|              Improvement %               |        88 |        88 |        88 |        88 |        87 |        87 |      -828 |     10201 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       607 |       652 |       664 |       674 |       684 |       699 |       727 |      1505 |
|                  jbird                   |        74 |        80 |        83 |        85 |        88 |        96 |       154 |     11706 |
|                    Δ                     |      -533 |      -572 |      -581 |      -589 |      -596 |      -603 |      -573 |     10201 |
|              Improvement %               |        88 |        88 |        88 |        87 |        87 |        86 |        79 |     10201 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1652 |      1538 |      1511 |      1486 |      1465 |      1420 |      1370 |      1505 |
|                  jbird                   |     13714 |     12711 |     12271 |     11935 |     11639 |     10671 |       148 |     11706 |
|                    Δ                     |     12062 |     11173 |     10760 |     10449 |     10174 |      9251 |     -1222 |     10201 |
|              Improvement %               |       730 |       726 |       712 |       703 |       694 |       651 |       -89 |     10201 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       189 |       358 |       530 |       623 |       681 |       690 |      1505 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11706 |
|                    Δ                     |         0 |      -157 |      -326 |      -498 |      -591 |      -649 |      -658 |     10201 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     10201 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |     10201 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10201 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     10201 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10201 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1505 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |     -3080 |     -3080 |     -3080 |     -3080 |     -3080 |     -3080 |     -3081 |     10201 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     10201 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1505 |
|                  jbird                   |       325 |       325 |       325 |       325 |       325 |       325 |       325 |     11706 |
|                    Δ                     |       -54 |       -54 |       -54 |       -54 |       -54 |       -54 |       -58 |     10201 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        15 |     10201 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16461 |     16499 |     16515 |     16540 |     16622 |     16703 |     16733 |      1505 |
|                  jbird                   |      1849 |      1849 |      1850 |      1850 |      1850 |      1865 |      1931 |     11706 |
|                    Δ                     |    -14612 |    -14650 |    -14665 |    -14690 |    -14772 |    -14838 |    -14802 |     10201 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |     10201 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1505 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |       666 |       666 |       666 |       666 |       666 |       666 |       666 |     10201 |
|              Improvement %               |     -9514 |     -9514 |     -9514 |     -9514 |     -9514 |     -9514 |     -9514 |     10201 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       624 |       667 |       678 |       688 |       700 |       728 |       743 |      1469 |
|                  jbird                   |        84 |        90 |        91 |        92 |        95 |       104 |       137 |     10549 |
|                    Δ                     |      -540 |      -577 |      -587 |      -596 |      -605 |      -624 |      -606 |      9080 |
|              Improvement %               |        87 |        87 |        87 |        87 |        86 |        86 |        82 |      9080 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       625 |       668 |       680 |       689 |       699 |       728 |       739 |      1469 |
|                  jbird                   |        85 |        92 |        93 |        94 |        97 |       106 |       129 |     10549 |
|                    Δ                     |      -540 |      -576 |      -587 |      -595 |      -602 |      -622 |      -610 |      9080 |
|              Improvement %               |        86 |        86 |        86 |        86 |        86 |        85 |        83 |      9080 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1603 |      1501 |      1474 |      1454 |      1430 |      1375 |      1346 |      1469 |
|                  jbird                   |     11946 |     11127 |     10991 |     10847 |     10487 |      9647 |      7277 |     10549 |
|                    Δ                     |     10343 |      9626 |      9517 |      9393 |      9057 |      8272 |      5931 |      9080 |
|              Improvement %               |       645 |       641 |       646 |       646 |       633 |       602 |       441 |      9080 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       187 |       349 |       515 |       607 |       667 |       677 |      1469 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     10549 |
|                    Δ                     |         0 |      -155 |      -317 |      -483 |      -575 |      -635 |      -645 |      9080 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |      9080 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1469 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      9080 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9080 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1469 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      9080 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9080 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1469 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |     -3083 |     -3083 |     -3083 |     -3083 |     -3083 |     -3083 |     -3084 |      9080 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        82 |      9080 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1469 |
|                  jbird                   |       324 |       324 |       324 |       324 |       324 |       324 |       324 |     10549 |
|                    Δ                     |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -59 |      9080 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9080 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16717 |     16753 |     16769 |     16794 |     16859 |     16957 |     17007 |      1469 |
|                  jbird                   |      1958 |      1959 |      1959 |      1959 |      1960 |      1974 |      2033 |     10549 |
|                    Δ                     |    -14759 |    -14794 |    -14810 |    -14835 |    -14899 |    -14983 |    -14974 |      9080 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |      9080 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1469 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      9080 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      9080 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1215 |      1299 |      1319 |      1339 |      1355 |      1381 |      1395 |       757 |
|                  jbird                   |        92 |        98 |        99 |       100 |       101 |       118 |       186 |      9772 |
|                    Δ                     |     -1123 |     -1201 |     -1220 |     -1239 |     -1254 |     -1263 |     -1209 |      9015 |
|              Improvement %               |        92 |        92 |        92 |        93 |        93 |        91 |        87 |      9015 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1216 |      1302 |      1321 |      1339 |      1357 |      1378 |      1388 |       757 |
|                  jbird                   |        93 |       100 |       101 |       102 |       103 |       114 |       189 |      9772 |
|                    Δ                     |     -1123 |     -1202 |     -1220 |     -1237 |     -1254 |     -1264 |     -1199 |      9015 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        86 |      9015 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       823 |       770 |       758 |       747 |       738 |       724 |       717 |       757 |
|                  jbird                   |     10889 |     10167 |     10079 |      9999 |      9903 |      8495 |      5388 |      9772 |
|                    Δ                     |     10066 |      9397 |      9321 |      9252 |      9165 |      7771 |      4671 |      9015 |
|              Improvement %               |      1223 |      1220 |      1230 |      1239 |      1242 |      1073 |       651 |      9015 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       192 |       360 |       524 |       621 |       679 |       689 |       757 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      9772 |
|                    Δ                     |        -1 |      -160 |      -328 |      -492 |      -589 |      -647 |      -657 |      9015 |
|              Improvement %               |         3 |        83 |        91 |        94 |        95 |        95 |        95 |      9015 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       757 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      9015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9015 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       757 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      9015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9015 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       757 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |     -6756 |     -6757 |     -6757 |     -6757 |     -6757 |     -6757 |     -6757 |      9015 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |      9015 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       757 |
|                  jbird                   |       445 |       445 |       445 |       445 |       445 |       445 |       445 |      9772 |
|                    Δ                     |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -302 |      9015 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        40 |      9015 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     32855 |     32915 |     32932 |     32965 |     33079 |     33161 |     33218 |       757 |
|                  jbird                   |      2243 |      2245 |      2245 |      2245 |      2245 |      2261 |      2508 |      9772 |
|                    Δ                     |    -30612 |    -30670 |    -30687 |    -30720 |    -30834 |    -30900 |    -30710 |      9015 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |      9015 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       757 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      9015 |
|              Improvement %               |     -8425 |     -8425 |     -8425 |     -8425 |     -8425 |     -8425 |     -8425 |      9015 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1244 |      1326 |      1347 |      1366 |      1394 |      1423 |      1442 |       741 |
|                  jbird                   |       113 |       122 |       123 |       124 |       126 |       146 |       163 |      7907 |
|                    Δ                     |     -1131 |     -1204 |     -1224 |     -1242 |     -1268 |     -1277 |     -1279 |      7166 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        90 |        89 |      7166 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1246 |      1327 |      1349 |      1367 |      1393 |      1421 |      1435 |       741 |
|                  jbird                   |       115 |       123 |       125 |       126 |       128 |       140 |       158 |      7907 |
|                    Δ                     |     -1131 |     -1204 |     -1224 |     -1241 |     -1265 |     -1281 |     -1277 |      7166 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        90 |        89 |      7166 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       804 |       755 |       743 |       733 |       718 |       703 |       694 |       741 |
|                  jbird                   |      8820 |      8223 |      8107 |      8043 |      7947 |      6879 |      6137 |      7907 |
|                    Δ                     |      8016 |      7468 |      7364 |      7310 |      7229 |      6176 |      5443 |      7166 |
|              Improvement %               |       997 |       989 |       991 |       997 |      1007 |       879 |       784 |      7166 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       193 |       353 |       512 |       608 |       667 |       675 |       741 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7907 |
|                    Δ                     |        -1 |      -161 |      -321 |      -480 |      -576 |      -635 |      -643 |      7166 |
|              Improvement %               |         3 |        83 |        91 |        94 |        95 |        95 |        95 |      7166 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       741 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      7166 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7166 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       741 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      7166 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7166 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       741 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |     -6759 |     -6760 |     -6760 |     -6760 |     -6760 |     -6760 |     -6760 |      7166 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |      7166 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       741 |
|                  jbird                   |       444 |       444 |       444 |       444 |       444 |       444 |       444 |      7907 |
|                    Δ                     |      -299 |      -299 |      -299 |      -299 |      -299 |      -299 |      -303 |      7166 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        41 |      7166 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     33373 |     33423 |     33440 |     33473 |     33620 |     33653 |     33703 |       741 |
|                  jbird                   |      2440 |      2441 |      2441 |      2441 |      2441 |      2458 |      2542 |      7907 |
|                    Δ                     |    -30933 |    -30982 |    -30999 |    -31032 |    -31179 |    -31195 |    -31161 |      7166 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |      7166 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       741 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |       671 |       671 |       671 |       671 |       671 |       671 |       671 |      7166 |
|              Improvement %               |     -8388 |     -8388 |     -8388 |     -8388 |     -8388 |     -8388 |     -8388 |      7166 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12706 |     12943 |     13083 |     13197 |     13328 |     13458 |     13458 |        77 |
|                  jbird                   |       361 |       383 |       390 |       393 |       398 |       418 |       466 |      2553 |
|                    Δ                     |    -12345 |    -12560 |    -12693 |    -12804 |    -12930 |    -13040 |    -12992 |      2476 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      2476 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12703 |     12935 |     13074 |     13197 |     13328 |     13452 |     13452 |        77 |
|                  jbird                   |       362 |       385 |       391 |       395 |       400 |       412 |       469 |      2553 |
|                    Δ                     |    -12341 |    -12550 |    -12683 |    -12802 |    -12928 |    -13040 |    -12983 |      2476 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      2476 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        77 |        76 |        76 |        75 |        74 |        74 |        77 |
|                  jbird                   |      2772 |      2609 |      2567 |      2543 |      2515 |      2393 |      2148 |      2553 |
|                    Δ                     |      2693 |      2532 |      2491 |      2467 |      2440 |      2319 |      2074 |      2476 |
|              Improvement %               |      3409 |      3288 |      3278 |      3246 |      3253 |      3134 |      2803 |      2476 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        40 |       204 |       373 |       536 |       644 |       704 |       704 |        77 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      2553 |
|                    Δ                     |        -9 |      -171 |      -340 |      -503 |      -611 |      -671 |      -671 |      2476 |
|              Improvement %               |        22 |        84 |        91 |        94 |        95 |        95 |        95 |      2476 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |      2476 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2476 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |      2476 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2476 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73753 |     73754 |     73754 |     73754 |     73754 |     73754 |     73754 |        77 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |    -73058 |    -73059 |    -73059 |    -73059 |    -73059 |    -73059 |    -73059 |      2476 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2476 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        77 |
|                  jbird                   |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      2553 |
|                    Δ                     |     -6046 |     -6047 |     -6047 |     -6047 |     -6047 |     -6047 |     -6047 |      2476 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        84 |        84 |      2476 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    328298 |    328729 |    328729 |    328729 |    328991 |    329493 |    329493 |        77 |
|                  jbird                   |      8611 |      8618 |      8618 |      8618 |      8618 |      8634 |      9045 |      2553 |
|                    Δ                     |   -319687 |   -320111 |   -320111 |   -320111 |   -320373 |   -320859 |   -320448 |      2476 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      2476 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        77 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |       684 |       684 |       684 |       684 |       684 |       684 |       684 |      2476 |
|              Improvement %               |     -6218 |     -6218 |     -6218 |     -6218 |     -6218 |     -6218 |     -6218 |      2476 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13030 |     13287 |     13427 |     13672 |     13894 |     14498 |     14498 |        74 |
|                  jbird                   |       602 |       618 |       637 |       649 |       654 |       675 |       721 |      1567 |
|                    Δ                     |    -12428 |    -12669 |    -12790 |    -13023 |    -13240 |    -13823 |    -13777 |      1493 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      1493 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13036 |     13279 |     13427 |     13664 |     13885 |     14488 |     14488 |        74 |
|                  jbird                   |       604 |       620 |       639 |       650 |       655 |       670 |       725 |      1567 |
|                    Δ                     |    -12432 |    -12659 |    -12788 |    -13014 |    -13230 |    -13818 |    -13763 |      1493 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      1493 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        77 |        75 |        74 |        73 |        72 |        69 |        69 |        74 |
|                  jbird                   |      1661 |      1618 |      1570 |      1543 |      1529 |      1482 |      1386 |      1567 |
|                    Δ                     |      1584 |      1543 |      1496 |      1470 |      1457 |      1413 |      1317 |      1493 |
|              Improvement %               |      2057 |      2057 |      2022 |      2014 |      2024 |      2048 |      1909 |      1493 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        40 |       199 |       350 |       517 |       616 |       674 |       674 |        74 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1567 |
|                    Δ                     |        -9 |      -166 |      -317 |      -484 |      -583 |      -641 |      -641 |      1493 |
|              Improvement %               |        22 |        83 |        91 |        94 |        95 |        95 |        95 |      1493 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |      1493 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1493 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |      1493 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1493 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73753 |     73754 |     73754 |     73754 |     73754 |     73754 |     73754 |        74 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |    -73066 |    -73067 |    -73067 |    -73067 |    -73067 |    -73067 |    -73067 |      1493 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1493 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        74 |
|                  jbird                   |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1567 |
|                    Δ                     |     -6049 |     -6050 |     -6050 |     -6050 |     -6050 |     -6050 |     -6050 |      1493 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        84 |        84 |      1493 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       333 |       334 |       334 |       334 |       334 |       334 |       334 |        74 |
|                  jbird                   |        10 |        10 |        10 |        10 |        10 |        10 |        11 |      1567 |
|                    Δ                     |      -323 |      -324 |      -324 |      -324 |      -324 |      -324 |      -323 |      1493 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      1493 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        74 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |       676 |       676 |       676 |       676 |       676 |       676 |       676 |      1493 |
|              Improvement %               |     -6145 |     -6145 |     -6145 |     -6145 |     -6145 |     -6145 |     -6145 |      1493 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       166 |       169 |       172 |       176 |       195 |       223 |      5793 |
|                  jbird                   |        52 |        57 |        58 |        59 |        61 |        67 |        93 |     16314 |
|                    Δ                     |      -101 |      -109 |      -111 |      -113 |      -115 |      -128 |      -130 |     10521 |
|              Improvement %               |        66 |        66 |        66 |        66 |        65 |        66 |        58 |     10521 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       155 |       167 |       170 |       174 |       178 |       190 |       217 |      5793 |
|                  jbird                   |        53 |        58 |        59 |        61 |        63 |        70 |        88 |     16314 |
|                    Δ                     |      -102 |      -109 |      -111 |      -113 |      -115 |      -120 |      -129 |     10521 |
|              Improvement %               |        66 |        65 |        65 |        65 |        65 |        63 |        59 |     10521 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6540 |      6039 |      5939 |      5827 |      5691 |      5143 |      4483 |      5793 |
|                  jbird                   |     19277 |     17647 |     17375 |     16911 |     16311 |     14871 |     10806 |     16314 |
|                    Δ                     |     12737 |     11608 |     11436 |     11084 |     10620 |      9728 |      6323 |     10521 |
|              Improvement %               |       195 |       192 |       193 |       190 |       187 |       189 |       141 |     10521 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       195 |       368 |       534 |       640 |       692 |       700 |      5793 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16314 |
|                    Δ                     |         0 |      -163 |      -336 |      -502 |      -608 |      -660 |      -668 |     10521 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |     10521 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5793 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     10521 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10521 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5793 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |     10521 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10521 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5793 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |     10521 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |     10521 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5793 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     16314 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        57 |     10521 |
|              Improvement %               |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -52 |     10521 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4143 |      4176 |      4184 |      4202 |      4215 |      4354 |      4399 |      5793 |
|                  jbird                   |      1417 |      1418 |      1418 |      1418 |      1418 |      1427 |      1444 |     16314 |
|                    Δ                     |     -2726 |     -2758 |     -2766 |     -2784 |     -2797 |     -2927 |     -2955 |     10521 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        67 |        67 |     10521 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5793 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |     10521 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |     10521 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       170 |       173 |       176 |       180 |       201 |       557 |      5632 |
|                  jbird                   |        53 |        58 |        60 |        61 |        62 |        70 |        96 |     15887 |
|                    Δ                     |      -105 |      -112 |      -113 |      -115 |      -118 |      -131 |      -461 |     10255 |
|              Improvement %               |        66 |        66 |        65 |        65 |        66 |        65 |        83 |     10255 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       159 |       172 |       175 |       178 |       183 |       197 |       478 |      5632 |
|                  jbird                   |        55 |        60 |        61 |        62 |        64 |        71 |        88 |     15887 |
|                    Δ                     |      -104 |      -112 |      -114 |      -116 |      -119 |      -126 |      -390 |     10255 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        82 |     10255 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6339 |      5871 |      5779 |      5683 |      5547 |      4979 |      1796 |      5632 |
|                  jbird                   |     18809 |     17247 |     16703 |     16495 |     16119 |     14383 |     10467 |     15887 |
|                    Δ                     |     12470 |     11376 |     10924 |     10812 |     10572 |      9404 |      8671 |     10255 |
|              Improvement %               |       197 |       194 |       189 |       190 |       191 |       189 |       483 |     10255 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       191 |       357 |       517 |       617 |       678 |       678 |      5632 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15887 |
|                    Δ                     |         0 |      -159 |      -325 |      -485 |      -585 |      -646 |      -646 |     10255 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     10255 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5632 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     10255 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10255 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5632 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |     10255 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10255 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5632 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |     10255 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |     10255 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5632 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     15887 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        57 |     10255 |
|              Improvement %               |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -52 |     10255 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4206 |      4239 |      4248 |      4264 |      4272 |      4415 |      4464 |      5632 |
|                  jbird                   |      1475 |      1476 |      1476 |      1476 |      1476 |      1485 |      1502 |     15887 |
|                    Δ                     |     -2731 |     -2763 |     -2772 |     -2788 |     -2796 |     -2930 |     -2962 |     10255 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        66 |        66 |     10255 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5632 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |     10255 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |     10255 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       250 |       274 |       278 |       284 |       323 |       335 |       355 |      3475 |
|                  jbird                   |        25 |        27 |        31 |        32 |        35 |        37 |        59 |     29504 |
|                    Δ                     |      -225 |      -247 |      -247 |      -252 |      -288 |      -298 |      -296 |     26029 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        83 |     26029 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       252 |       275 |       280 |       286 |       325 |       335 |       357 |      3475 |
|                  jbird                   |        27 |        29 |        33 |        34 |        37 |        39 |        59 |     29504 |
|                    Δ                     |      -225 |      -246 |      -247 |      -252 |      -288 |      -296 |      -298 |     26029 |
|              Improvement %               |        89 |        89 |        88 |        88 |        89 |        88 |        83 |     26029 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3997 |      3657 |      3601 |      3519 |      3099 |      2991 |      2816 |      3475 |
|                  jbird                   |     39933 |     36671 |     32175 |     31055 |     28479 |     27279 |     16890 |     29504 |
|                    Δ                     |     35936 |     33014 |     28574 |     27536 |     25380 |     24288 |     14074 |     26029 |
|              Improvement %               |       899 |       903 |       794 |       782 |       819 |       812 |       500 |     26029 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       100 |       174 |       244 |       286 |       312 |       317 |      3475 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     29504 |
|                    Δ                     |         0 |       -68 |      -142 |      -212 |      -254 |      -280 |      -285 |     26029 |
|              Improvement %               |         0 |        68 |        82 |        87 |        89 |        90 |        90 |     26029 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3475 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     26029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26029 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3475 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     26029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26029 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3475 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -6 |     26029 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        43 |     26029 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3475 |
|                  jbird                   |       252 |       252 |       252 |       252 |       252 |       252 |       252 |     29504 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |      -102 |     26029 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     26029 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8545 |      8577 |      8577 |      8577 |      8593 |      8741 |      8785 |      3475 |
|                  jbird                   |       788 |       788 |       788 |       788 |       788 |       788 |       896 |     29504 |
|                    Δ                     |     -7757 |     -7789 |     -7789 |     -7789 |     -7805 |     -7953 |     -7889 |     26029 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        90 |     26029 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3475 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     26029 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     26029 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11182 |     11346 |     11461 |     11788 |     12591 |     13631 |     13631 |        86 |
|                  jbird                   |      1727 |      1763 |      1774 |      1785 |      1797 |      1938 |      2065 |       561 |
|                    Δ                     |     -9455 |     -9583 |     -9687 |    -10003 |    -10794 |    -11693 |    -11566 |       475 |
|              Improvement %               |        85 |        84 |        85 |        85 |        86 |        86 |        85 |       475 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11175 |     11346 |     11461 |     11788 |     12583 |     13626 |     13626 |        86 |
|                  jbird                   |      3461 |      3492 |      3506 |      3531 |      3555 |      4008 |      4429 |       561 |
|                    Δ                     |     -7714 |     -7854 |     -7955 |     -8257 |     -9028 |     -9618 |     -9197 |       475 |
|              Improvement %               |        69 |        69 |        69 |        70 |        72 |        71 |        67 |       475 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        89 |        88 |        87 |        85 |        79 |        73 |        73 |        86 |
|                  jbird                   |       579 |       567 |       564 |       561 |       556 |       516 |       484 |       561 |
|                    Δ                     |       490 |       479 |       477 |       476 |       477 |       443 |       411 |       475 |
|              Improvement %               |       551 |       544 |       548 |       560 |       604 |       607 |       563 |       475 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        40 |       227 |       403 |       594 |       704 |       772 |       772 |        86 |
|                  jbird                   |        39 |        41 |        41 |        42 |        42 |        42 |        42 |       561 |
|                    Δ                     |        -1 |      -186 |      -362 |      -552 |      -662 |      -730 |      -730 |       475 |
|              Improvement %               |         2 |        82 |        90 |        93 |        94 |        95 |        95 |       475 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        86 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       475 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        86 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       475 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        86 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       561 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       475 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       475 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        86 |
|                  jbird                   |      9395 |      9560 |      9560 |      9560 |      9560 |      9568 |      9609 |       561 |
|                    Δ                     |      2501 |      2666 |      2666 |      2666 |      2666 |      2674 |      2715 |       475 |
|              Improvement %               |       -36 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       475 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       330 |       331 |       331 |       331 |       331 |       335 |       335 |        86 |
|                  jbird                   |       107 |       107 |       107 |       107 |       107 |       107 |       108 |       561 |
|                    Δ                     |      -223 |      -224 |      -224 |      -224 |      -224 |      -228 |      -227 |       475 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        68 |        68 |       475 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        86 |
|                  jbird                   |     56372 |     56415 |     56415 |     56415 |     56415 |     56415 |     56421 |       561 |
|                    Δ                     |     56108 |     56151 |     56151 |     56151 |     56151 |     56151 |     56157 |       475 |
|              Improvement %               |    -21253 |    -21269 |    -21269 |    -21269 |    -21269 |    -21269 |    -21272 |       475 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        76 |        78 |        87 |       112 |     12713 |
|                  jbird                   |        20 |        22 |        22 |        23 |        23 |        25 |        71 |     38643 |
|                    Δ                     |       -53 |       -52 |       -53 |       -53 |       -55 |       -62 |       -41 |     25930 |
|              Improvement %               |        73 |        70 |        71 |        70 |        71 |        71 |        37 |     25930 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        75 |        76 |        78 |        79 |        91 |       107 |     12713 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        28 |        65 |     38643 |
|                    Δ                     |       -52 |       -51 |       -52 |       -53 |       -54 |       -63 |       -42 |     25930 |
|              Improvement %               |        70 |        68 |        68 |        68 |        68 |        69 |        39 |     25930 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        13 |        13 |        13 |        11 |         9 |     12713 |
|                  jbird                   |        49 |        45 |        45 |        43 |        43 |        40 |        14 |     38643 |
|                    Δ                     |        35 |        31 |        32 |        30 |        30 |        29 |         5 |     25930 |
|              Improvement %               |       250 |       221 |       246 |       231 |       231 |       264 |        56 |     25930 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        54 |        77 |       101 |       115 |       124 |       124 |     12713 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     38643 |
|                    Δ                     |         0 |       -22 |       -45 |       -69 |       -83 |       -92 |       -92 |     25930 |
|              Improvement %               |         0 |        41 |        58 |        68 |        72 |        74 |        74 |     25930 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12713 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     25930 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25930 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12713 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     25930 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25930 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12713 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |        24 |        24 |        24 |        24 |        24 |        24 |        21 |     25930 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -13 |     25930 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12713 |
|                  jbird                   |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     38643 |
|                    Δ                     |        83 |        83 |        83 |        83 |        83 |        83 |        78 |     25930 |
|              Improvement %               |      -638 |      -638 |      -638 |      -638 |      -638 |      -638 |      -433 |     25930 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1152 |      1152 |      1153 |      1160 |      1160 |      1175 |      1215 |     12713 |
|                  jbird                   |       548 |       548 |       548 |       548 |       548 |       560 |       582 |     38643 |
|                    Δ                     |      -604 |      -604 |      -605 |      -612 |      -612 |      -615 |      -633 |     25930 |
|              Improvement %               |        52 |        52 |        52 |        53 |        53 |        52 |        52 |     25930 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12713 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |       176 |       176 |       176 |       176 |       176 |       176 |       174 |     25930 |
|              Improvement %               |     -8800 |     -8800 |     -8800 |     -8800 |     -8800 |     -8800 |     -4350 |     25930 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       237 |       243 |       257 |       264 |       304 |       325 |      3987 |
|                  jbird                   |        23 |        25 |        26 |        27 |        28 |        29 |        64 |     33833 |
|                    Δ                     |      -195 |      -212 |      -217 |      -230 |      -236 |      -275 |      -261 |     29846 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        80 |     29846 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       219 |       239 |       245 |       259 |       266 |       305 |       320 |      3987 |
|                  jbird                   |        24 |        27 |        28 |        29 |        29 |        32 |        65 |     33833 |
|                    Δ                     |      -195 |      -212 |      -217 |      -230 |      -237 |      -273 |      -255 |     29846 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        80 |     29846 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4223 |      4111 |      3889 |      3783 |      3289 |      3075 |      3987 |
|                  jbird                   |     43796 |     39295 |     38303 |     36991 |     36095 |     34303 |     15707 |     33833 |
|                    Δ                     |     39204 |     35072 |     34192 |     33102 |     32312 |     31014 |     12632 |     29846 |
|              Improvement %               |       854 |       830 |       832 |       851 |       854 |       943 |       411 |     29846 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       117 |       202 |       293 |       343 |       375 |       381 |      3987 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     33833 |
|                    Δ                     |         0 |       -86 |      -171 |      -262 |      -312 |      -344 |      -350 |     29846 |
|              Improvement %               |         0 |        74 |        85 |        89 |        91 |        92 |        92 |     29846 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      3987 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     29846 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29846 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      3987 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     29846 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29846 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      3987 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -805 |     29846 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     29846 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      3987 |
|                  jbird                   |       149 |       149 |       149 |       149 |       149 |       149 |       149 |     33833 |
|                    Δ                     |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -65 |     29846 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |     29846 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7068 |      7082 |      7082 |      7090 |      7102 |      7242 |      7277 |      3987 |
|                  jbird                   |       691 |       691 |       691 |       691 |       691 |       691 |       755 |     33833 |
|                    Δ                     |     -6377 |     -6391 |     -6391 |     -6399 |     -6411 |     -6551 |     -6522 |     29846 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     29846 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      3987 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     29846 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |     29846 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       336 |       360 |       367 |       372 |       380 |       400 |       434 |      2702 |
|                  jbird                   |        16 |        18 |        18 |        18 |        19 |        19 |        62 |     47141 |
|                    Δ                     |      -320 |      -342 |      -349 |      -354 |      -361 |      -381 |      -372 |     44439 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        86 |     44439 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       338 |       362 |       369 |       374 |       381 |       394 |       427 |      2702 |
|                  jbird                   |        18 |        19 |        20 |        20 |        20 |        21 |        55 |     47141 |
|                    Δ                     |      -320 |      -343 |      -349 |      -354 |      -361 |      -373 |      -372 |     44439 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        87 |     44439 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2973 |      2777 |      2727 |      2687 |      2635 |      2499 |      2305 |      2702 |
|                  jbird                   |     61069 |     56767 |     54943 |     54303 |     53823 |     51519 |     16227 |     47141 |
|                    Δ                     |     58096 |     53990 |     52216 |     51616 |     51188 |     49020 |     13922 |     44439 |
|              Improvement %               |      1954 |      1944 |      1915 |      1921 |      1943 |      1962 |       604 |     44439 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       112 |       199 |       287 |       340 |       370 |       370 |      2702 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     47141 |
|                    Δ                     |         0 |       -81 |      -168 |      -256 |      -309 |      -339 |      -339 |     44439 |
|              Improvement %               |         0 |        72 |        84 |        89 |        91 |        92 |        92 |     44439 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2702 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     44439 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     44439 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2702 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     44439 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     44439 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2702 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |     -2669 |     -2669 |     -2669 |     -2669 |     -2669 |     -2669 |     -2670 |     44439 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     44439 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2702 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     47141 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -115 |     44439 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        59 |     44439 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8939 |      8954 |      8962 |      8970 |      8978 |      9118 |      9154 |      2702 |
|                  jbird                   |       538 |       538 |       538 |       538 |       538 |       538 |       574 |     47141 |
|                    Δ                     |     -8401 |     -8416 |     -8424 |     -8432 |     -8440 |     -8580 |     -8580 |     44439 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |     44439 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2702 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |      -581 |      -581 |      -581 |      -581 |      -581 |      -581 |      -581 |     44439 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     44439 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67375 |     73087 |     75327 |     77695 |     80319 |     94143 |    130666 |     12633 |
|                  jbird                   |      7083 |      7711 |      7795 |      7959 |      8167 |      8799 |     92750 |     90147 |
|                    Δ                     |    -60292 |    -65376 |    -67532 |    -69736 |    -72152 |    -85344 |    -37916 |     77514 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        91 |        29 |     77514 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     68916 |     74687 |     76991 |     79359 |     82047 |     93503 |    122292 |     12633 |
|                  jbird                   |      8583 |      9335 |      9423 |      9591 |      9879 |     10879 |     63666 |     90147 |
|                    Δ                     |    -60333 |    -65352 |    -67568 |    -69768 |    -72168 |    -82624 |    -58626 |     77514 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        48 |     77514 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        13 |        13 |        12 |        11 |         8 |     12633 |
|                  jbird                   |       141 |       130 |       128 |       126 |       122 |       114 |        11 |     90147 |
|                    Δ                     |       126 |       116 |       115 |       113 |       110 |       103 |         3 |     77514 |
|              Improvement %               |       840 |       829 |       885 |       869 |       917 |       936 |        38 |     77514 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       226 |       437 |       644 |       764 |       837 |       837 |     12633 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     90147 |
|                    Δ                     |         0 |      -195 |      -406 |      -613 |      -733 |      -806 |      -806 |     77514 |
|              Improvement %               |         0 |        86 |        93 |        95 |        96 |        96 |        96 |     77514 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     12633 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     77514 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77514 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     12633 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     77514 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77514 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     12633 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -6 |     77514 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         7 |     77514 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     12633 |
|                  jbird                   |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     90147 |
|                    Δ                     |         5 |         4 |         4 |         4 |         4 |         4 |         0 |     77514 |
|              Improvement %               |        -7 |        -6 |        -6 |        -6 |        -6 |        -6 |         0 |     77514 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1858 |      1875 |      1882 |      1890 |      1898 |      2042 |      2083 |     12633 |
|                  jbird                   |       193 |       193 |       193 |       193 |       193 |       194 |       252 |     90147 |
|                    Δ                     |     -1665 |     -1682 |     -1689 |     -1697 |     -1705 |     -1848 |     -1831 |     77514 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        88 |     77514 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     12633 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        77 |        77 |        77 |        77 |        77 |        77 |        75 |     77514 |
|              Improvement %               |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     -1250 |     77514 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1796 |      1905 |      1936 |      1978 |      2004 |      2064 |      2094 |       515 |
|                  jbird                   |       321 |       330 |       336 |       344 |       350 |       375 |       474 |      2925 |
|                    Δ                     |     -1475 |     -1575 |     -1600 |     -1634 |     -1654 |     -1689 |     -1620 |      2410 |
|              Improvement %               |        82 |        83 |        83 |        83 |        83 |        82 |        77 |      2410 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1799 |      1906 |      1937 |      1979 |      2004 |      2060 |      2100 |       515 |
|                  jbird                   |       721 |       746 |       755 |       765 |       776 |       812 |      1037 |      2925 |
|                    Δ                     |     -1078 |     -1160 |     -1182 |     -1214 |     -1228 |     -1248 |     -1063 |      2410 |
|              Improvement %               |        60 |        61 |        61 |        61 |        61 |        61 |        51 |      2410 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       557 |       525 |       517 |       506 |       499 |       485 |       477 |       515 |
|                  jbird                   |      3113 |      3033 |      2973 |      2911 |      2861 |      2667 |      2108 |      2925 |
|                    Δ                     |      2556 |      2508 |      2456 |      2405 |      2362 |      2182 |      1631 |      2410 |
|              Improvement %               |       459 |       478 |       475 |       475 |       473 |       450 |       342 |      2410 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       135 |       246 |       354 |       417 |       455 |       455 |       515 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2925 |
|                    Δ                     |         1 |      -101 |      -212 |      -320 |      -383 |      -421 |      -421 |      2410 |
|              Improvement %               |        -3 |        75 |        86 |        90 |        92 |        93 |        93 |      2410 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       515 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |      2410 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2410 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       515 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      2410 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2410 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       515 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |     -3931 |     -3894 |     -3894 |     -3894 |     -3894 |     -3890 |     -3867 |      2410 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      2410 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       515 |
|                  jbird                   |      1710 |      1719 |      1719 |      1719 |      1719 |      1720 |      1732 |      2925 |
|                    Δ                     |       828 |       837 |       837 |       837 |       837 |       838 |       846 |      2410 |
|              Improvement %               |       -94 |       -95 |       -95 |       -95 |       -95 |       -95 |       -95 |      2410 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       515 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2925 |
|                    Δ                     |       -34 |       -34 |       -34 |       -34 |       -34 |       -34 |       -34 |      2410 |
|              Improvement %               |        76 |        76 |        76 |        76 |        76 |        76 |        76 |      2410 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       515 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |      2202 |      2240 |      2240 |      2240 |      2240 |      2244 |      2267 |      2410 |
|              Improvement %               |      -438 |      -445 |      -445 |      -445 |      -445 |      -446 |      -451 |      2410 |

<p>
</details>

