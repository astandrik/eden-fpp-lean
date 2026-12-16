# Local verification record

**Kernel replay completed.** The stock Lean checker started with an empty environment and replayed Article40 with its transitive imports. The command exited with code 0 after 21669.138 seconds. [Checker output](reference/fresh.log) · [Bound inputs and return code](reference/fresh.json)

The same checker process was suspended and resumed. The recorded interval from suspension to the request to resume was 4391.355 seconds. We report the raw elapsed times without deducting this interval. The replay phase includes setup. Its CPU time is listed separately. The timings should not be used as an uninterrupted benchmark.

## Build and replay

- Lean (version 4.33.1, arm64-apple-darwin24.6.0, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
- The local extension was compiled from source in a new directory on top of 337 previously checked modules from v4. The compiler recorded 498 extension modules, of which 492 are in the import closure of Article40. The other 6 support controls. The fresh replay includes every import of Article40. Test-only modules have separate compiler receipts.
- The compiler produced 666 axiom reports covering 665 distinct names in the extension. The union of reported axioms is propext, Classical.choice and Quot.sound. The [actual theorem types](reference/logs/Article40.log) and [module receipts](reference/build.json) are included.
- A model-only module generated 22 reference types. Three positive consumers succeeded. All 19 changed statements were rejected at the intended use by a type mismatch. The diagnostic checker also rejected eight malformed transcripts, including switched goals. [Model-only output](reference/audit/Expected40.log) · [Positive consumers](reference/audit/Assert40.log) · [Intended failures](reference/audit/Altered40.log)

The following wall times include verification of the recorded imports and setup for each successful command. Cumulative CPU time can exceed elapsed time with concurrent workers. They are measurements of this local run. Repeating the earlier v4 build is a separate cost.

| Phase | Start, UTC | Elapsed seconds | CPU seconds |
|---|---|---:|---:|
| build | 2026-12-16T05:46:43+00:00 | 5609.101 | 13043.200 |
| audit | 2026-12-16T07:20:20+00:00 | 76.442 | 85.908 |
| replay | 2026-12-16T17:08:36+00:00 | 21682.127 | 16648.835 |

## Declaration graph

The Lean visitor followed 21913 declarations and 87097 direct references in 636 local modules. It omitted library internals. 3196 shared declarations agree with the v4 record. The body column follows only references occurring in a declaration value, including those that also occur in its type. A declaration can occur under more than one root.

| Root | Full reachability | Body reachability |
|---|---:|---:|
| EdenForty.two_fifths_limit | 21833 | 21817 |
| EdenForty.sharper_limit | 21903 | 21887 |
| EdenForty.million | 21903 | 21887 |
| EdenForty.separate_windows | 21859 | 21843 |
| EdenForty.separate_tails | 21851 | 21835 |
| EdenForty.lower | 19545 | 19532 |
| Eden897.upper | 2557 | 2554 |
| EdenForty.Packed.allExact01 | 6589 | 6588 |
| EdenForty.Packed.allPriced01 | 10046 | 10045 |

All 153 row modules and 133 pricing modules have paths from the lower bound through declaration bodies. That search found 1,269 coordinate blocks and 3,136 interval blocks. The upper endpoint reaches the 168 original sign groups for certificate #897. The audit deliberately removed five required dependencies in memory and detected all five omissions.

[Open the offline map](eden-lean-map.html) · [Path witnesses](reference/audit/dependencies.json) · [Full edge list](reference/audit/proof.tsv) · [Audit record](reference/audit/verified.json)

## Coverage and independent calculations

[Coverage](coverage.json) records the signed arrays for 7,191 rows, 2,869,209 cells, the five interval plans and the number of covered pairs. [Envelope results](envelopes.json) give the maximizing indices, the budget and the exact margin of each plan. [Final scalars](scalars.json) include the moment bound and both probability budgets. These independent checks can be repeated without the Lean toolchain.

The checks establish the formal statements in this package. They do not constitute external peer review. The larger lower endpoint in Section 8.2 has a separate external certificate.

The compilation manifest identifies the original audit inputs. The distributed source manifest also covers the guide and the external certificate. The declaration catalogue and all 498 Lean sources are byte-identical across the two packages. The inner foundation archive retains all 226 base build inputs unchanged. See [Packaging checks](reference/packaging.json).

Theorem 3 uses the earlier ArticleV4 replay in base/foundation.zip. Its IndependentAxis.enclosure and 337 object hashes are checked separately from the Article40 graph. The phase timings in [the log](reference/timings.json) refer to the original compilation manifest.
