# Verification record for the sixth edition

The reference run checked the three statements in [ArticleV6](../src/ArticleV6.lean) and their dependencies. Use [record.py](../record.py) to recompute this report from the archived files. This is a record of internal verification. It is not independent external peer review.

## What ran

| Stage | Measurement |
| --- | --- |
| Local sources | 3,575 modules and 3,591 object and auxiliary files, starting from zero local objects |
| Build start in UTC | 2026-12-19T11:46:41+00:00 |
| Last module in UTC | 2026-12-19T15:39:46+00:00 |
| Elapsed build span | 3 h 53 min 5 s, including waits and overlaps |
| Sum of individual successful compilation times | 25689.712 s |
| Sum of process CPU times for successful compilations | 23647.828 s |
| Largest single compiler process RSS | 8,659,599,360 bytes |
| One full stock kernel replay | **13454.474 s**, or 3 h 44 min 14 s |
| Replay process CPU time | 12576.836 s |
| Replay peak RSS | 9,418,211,328 bytes |

These numbers are separate measurements on an Apple silicon machine. The build span includes periods of shared use and resource waits. Individual module times overlap. The peak for a single compiler process is not the sum of concurrent memory use. Pilot trees and unsuccessful attempts are excluded from successful module totals. The reader runs its ordinary build sequentially. The one full replay uses the same command in both procedures. No speed comparison is inferred from the different workloads.

## The statements and controls

* The [model](../src/AxisIndependent.lean) is checked independently of the numerical estimates. [CheckLow.lean](audit/CheckLow.lean) imports only the lower branch and the probability equivalence, giving the stronger lower result on the original field. [CheckUpper.lean](audit/CheckUpper.lean) proves the corresponding single-branch limit with the upper bound. [CheckSites.lean](audit/CheckSites.lean) proves the mean infimum formula and the limit of the largest reached axial index divided by time without a monotonicity assumption. [MeaningV6.lean](audit/MeaningV6.lean) distinguishes uniqueness of a limit from satisfaction of the numerical inequalities.
* [ExpectedV6](audit/ExpectedV6.lean) gives separately elaborated targets. All 16 declarations in [AssertV6](audit/AssertV6.lean) passed direct application to their literal types, the printed-type checks and the axiom checks. The allowed logical axioms were propext, Classical.choice and Quot.sound. See [AssertV6.log](audit/AssertV6.log), [ArticleV6.log](ArticleV6.log), [V6Lower.log](V6Lower.log) and [X6Upper.log](X6Upper.log).
* [AlteredV6](audit/AlteredV6.lean) is intentionally invalid. Its 54 changed statements were rejected with the required types, positions and diagnostics. In-memory substitutions of pairs of diagnostic types were rejected in all 1,431 cases. [CheckCut.lean](audit/CheckCut.lean) establishes the strict difference between two row conventions. [CheckRaw.lean](audit/CheckRaw.lean) proves an explicitly negative raw coefficient and tests the premium at a clipped boundary. The audit files are separate tests and do not appear as additional proof inputs.
* There are 5,938 compiled-module axiom reports for 5,937 distinct declarations. The lower estimate is printed in two modules. A separate name index specifies 282 abbreviated names in full.
* The trace lists 223,011 local declarations in 3,524 owning modules, with 771,155 links. Paths using only declaration bodies from the combined result reach 222,863 declarations, including the result itself. The lower and upper roots separately reach 168,447 and 54,382. These sets may overlap. The build input count is a different quantity.
* The proof-value checks found all 144 lower centres and their fitted contacts, all 147 rectangles, 3511 leaves and 45084 column occurrences. They also found all 2486 upper contact checks and 171 shared-matrix theorems. Every one of the 3724 terminal projection checks was followed to the correct owner through proof bodies. The graph includes independent controls. A reference confined to a type is not accepted as a path to the required proofs.

The module labels of generated equation theorems require special care. The audit checked the underlying definition and all local references of each such equation when its reported owner lay outside a caller's import closure. It kept the reported labels. See the ownership section of [audit.json](audit/audit.json). Direct checks on the finite events also distinguish a required joint statement from a marginal consequence that happens to refer back to it.

## Record layout

[summary.json](summary.json) gives the programmatic summary. [records.json](records.json) contains each source, dependency, log and object fingerprint, with the flags, timing and memory of the successful invocation. [logs.json](logs.json) contains the corresponding compilation output. The [audit receipt](audit-receipt.json) binds the results to these inputs and the exact [proof trace](audit/proof.tsv).

The final command was run from the compiled object directory on the complete import graph.

~~~sh
leanchecker -v --fresh ArticleV6
~~~

[replay-start.json](replay-start.json), [replay.log](replay.log), [replay-result.json](replay-result.json) and [replay.json](replay.json) record the binding before the run, the output, the process results and the binding after rechecking all inputs. The program required exit code zero and the exact expected message. These files can document a run but cannot serve as proof inputs.

The [original numerical replay](arithmetic/upper-original-replay.json) and the [additional UBSan pass](arithmetic/upper-sanitized.json) concern the two variants of the separate integer verification. They neither enter the Lean proof nor measure the full kernel replay.
