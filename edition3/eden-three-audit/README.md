# A common model for three Eden first-passage theorems

This local verification kit checks the statements on a single probability space. It uses Lean 4.33.1 and the existing independently compiled inputs. A traversal records dependencies occurring in declaration types and proof terms, separately from the import graph.

## What is checked

- [The field and the three source statements](common/EdenCommon.lean) use the exact same definitions in both versions of the lower certificate. [InMean](common/InMean.lean) proves convergence of the expected absolute error to zero.
- [ReviewOne](common/ReviewOne.lean) consumes the original two certificates. [ReviewThree](common/ReviewThree.lean) separately consumes the sharper certificates. [ReviewTwo](common/ReviewTwo.lean) checks the expectation, five tails, two marginal probabilities and the joint event.
- [EdenSuite](common/EdenSuite.lean) places all statements in one environment. The stronger interval implies the first interval there. A separate check of the original proof is retained. In the common environment [T2Early](common/peak/T2Early.lean) uses the six-window lower certificate. The standalone finite-distance kit uses five windows. The common run rebuilds the affected dependent modules.
- [EdenWalk](physical/EdenWalk.lean) transports the same field to the edge set of the simple graph on ℤ² with taxicab adjacency. [WalkSteps](physical/WalkSteps.lean) shows that reaching the line by a closed threshold is equivalent almost surely to the existence of a finite list of steps within this threshold. [WalkHarris](physical/WalkHarris.lean) treats the two late events under the common product law. [WalkTwo](physical/WalkTwo.lean) gives two routes to the joint bound.
- [WalkAll](physical/WalkAll.lean) expands all endpoints in the graph formulation. [WalkMean](physical/WalkMean.lean) combines a strictly stronger lower bound on the finite expectation with the improvement from [MeanSlack](physical/MeanSlack.lean) and [MeanInterval](physical/MeanInterval.lean). The finite upper bound uses the ordinary verified prices and a negative exponential moment.
- [Block 5064](physical/Witness5064.lean) checks the exact integer slack at word 10,371,572 and mask 1 and the physical row at that index. An external scalar scan selected the index. The Lean calculation makes no claim of global minimality.
- [Import selection](common/common.py), [the joint build](common/suite.py), [dependencies in the terms](physical/edges.py), [literal checks](physical/audit.py) and [negative controls](physical/negative.py) are included. In the tests an intentional type error counts only on the expected line.

## Reproduction

Use the three exact input releases, each in its own directory. Start with their full verification. Preserve the corresponding work directories. The suite reads these compiled inputs without modifying them. Set absolute paths for EDEN_LEAN_BIN, EDEN_PROJECT, EDEN_KIT, EDEN_V2 and EDEN_FINITE in your shell. EDEN_KIT points to the fully verified eden-paper-kernel, EDEN_V2 to eden-kernel-v2 and EDEN_FINITE to eden-theorem2-kernel. The first two variables follow the instructions in the base release. The compiler, pinned dependencies and binary object format must match the supplied fingerprints. The recorded platform is little-endian arm64 macOS.

Run these commands from the extracted suite directory, using Python 3.12 and Git.

~~~sh
python3.12 -IB verify_all.py audit
python3.12 -IB verify_all.py fresh
~~~

The audit command only checks the manifest and archived reports. The fresh command also checks the local inputs and compiles the suite. It requires an unused extraction. To continue an interrupted run in the same verified environment use `python3.12 -IB verify_all.py full`. The common build can reuse matching receipts. Other checks may be repeated. Use a newly extracted directory when changing inputs. The two separate lower-certificate environments must remain distinct. Keep LEAN_PATH unset when starting the driver.

The standalone finite-distance calculation is long. This suite checks its inputs, object hashes and dependency bindings, then reuses them for the combined result. The standalone calculation must have succeeded before running the suite. Replaying a module with leanchecker checks declarations from that module relative to its imports. The numerical rows are checked during compilation of the input releases. The Python scripts do not add axioms to Lean.

The acceptance record requires an exit code of zero and the final line

~~~text
PASS all three Eden statements, the common deterministic limit, mean and joint event.
~~~

Read [the reports](reference/evidence.json) for the checked names and per-module inputs. The five compressed graph summaries in reference record the checked declarations, edge counts and canonical hashes. A full run also writes the underlying tab-separated dependency lists under physical/work/graph.

This is internal verification. The files and checks make no claim of external scientific peer review.
