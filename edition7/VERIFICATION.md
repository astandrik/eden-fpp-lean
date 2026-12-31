# Verification record · seventh edition

This release contains two upper witnesses. Use the default graph for the interval on the title page and in §18.2. The [machine-readable results](verification.json) separate the archived checker output, accessibility of the proof data and numerical comparisons.

## Lean 4.33.1

| Target | Scope | Result |
|---|---|---|
| `ArticleRim7` | 5,707 modules, 5,723 output files | One fresh stock replay, 62,077.246 seconds on the monotonic timer |
| `UpperRim7` | 2,384 modules, matching subset | One fresh stock replay, 18,752.952 seconds on the monotonic timer |
| `ArticleV7` | First pair only, 6,443 modules | Clean compilation and 137 fresh plus 621 import-relative groups |
| `V7Front.revised` | Eight additional modules, 32 axiom reports | Import-relative replay on the current graph, ten altered types and 45 exchanges rejected |
| `FiveOptima7` | 102 modules, 283 axiom reports | Fresh replay, 28 altered types, 378 exchanges and a checked application to the current joint result |
| `ExtraStatement7` | 109 modules, 17 altered types, 136 exchanges | Fresh replay of the additional contact restriction |

The [current replay](proof/reference/current/replay.json) used an independent copy of the previously compiled objects. It started from an empty checker environment. Before and after the run we verified the source and output files, tools and dependency profile. The original convolution appears in the actual lower branch. This record makes no claim of a new full compilation of the current sources or a monolithic replay of the earlier first-pair theorem. CPU time on the current replay was 56,033.062 seconds and peak process RSS was 7.223 GiB. These figures describe one run on a Mac and exclude compilation. Each of the two full numerical replays in the next table had one pause. The UTC interval measures time between the signals. CPU and monotonic readings are reported as measured, without subtracting UTC intervals.

The source checker reads every requested axiom list, including wrapped lines. `EdenArticle7.joint_rim` reports only `propext`, `Classical.choice` and `Quot.sound`. The 14 statements agree with independent specifications and direct Lean expressions. The stored diagnostic tests identify all 41 altered statements and all 820 pair swaps. The trace contains 1,062,631 local declarations and 8,416,204 edges, including type and structural references. Following proof bodies from the combined theorem reaches 1,062,377 declarations. [The module reader](proof/reference/README.md) explains duplicate equations and coverage.

We repeated the statement and trace audit on a separate copy of the current objects. The [new record](verification/repeated-audit/verified.json) matches the stored trace, occurrence catalog and diagnostics. The two readings use the same compiler and numerical witnesses.

### Timing by attempt

All dates are UTC. The [timing data](verification.json) bind each pause to the SHA-256 of that attempt's start file. Earlier, unrelated attempts contribute no time to these figures.

| Root | Start | Stopped | Resumed | Finish | Paused, s (UTC) | Monotonic, s | CPU, s |
|---|---|---|---|---|---:|---:|---:|
| `ArticleRim7` | 2026-12-30 05:38:34 | 2026-12-30 11:08:19.657727 | 2026-12-30 12:08:55.657354 | 2026-12-30 22:53:11 | 3,636.000 | 62,077.246 | 56,033.062 |
| `UpperRim7` | 2026-12-28 14:08:33 | 2026-12-28 15:53:46.173 | 2026-12-28 17:14:16.812 | 2026-12-28 20:18:55 | 4,830.639 | 18,752.952 | 16,257.580 |

The [time application](verification/revised-time.json) imports the exact current result. The [physical comparison](verification/application.json) uses 58 byte-identical common modules and the [additional contact proof](verification/extra/passed.json) covers a closure of 109 modules.

## Numerical comparisons

| Certificate | Normalized speed numerator | Triples | Classes | Products | Vectors | Price assignments |
|---|---:|---:|---:|---:|---:|---:|
| Theorem 1 | 244709069338783178 | 2,486 | 483 | 495 | 17,723 | 14,657,018 |
| §18.2 | 244709083731903178 | 2,486 | 503 | 515 | 18,542 | 15,435,315 |

Divide each numerator by 10¹⁷ to get the certified lower speed. Each integer run reconstructed 74,969,136 physical entries from its own data. The 76,753,116 aligned comparisons count the extended geometry. The separate upper submission used 2,601 rectangles and directed floating-point error bounds. We matched all six files for the two public candidate programs to their cited Git blobs and reran both. Their returned intervals agree with the respective claims. The six-bin program's lower number is weaker than the five-bin theorem.

The fixed-family calculation recovers 75 rows, five optima and the effect of one further physical contact. Its restriction on improvements by changing twelve coefficients is a statement about that particular comparison.

## Article and release

The 61-page PDF has 63 section bookmarks, 50 distinct HTTPS destinations and 20 embedded fonts. The embedded ZIP was extracted and a second PDF reproduced the first byte for byte. The source index verifies 219 occurrences of 197 printed names. The proof map was exercised offline in English and Russian. The table calculator passed checks at 248 distances and 43 times and rejected 35 altered witnesses.

These are local verification records. The named earlier community reviews concern their original inputs. There has been no external scientific peer review of this full package.
