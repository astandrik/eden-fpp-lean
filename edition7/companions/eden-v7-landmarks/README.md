# Prespecified distances on a common field

A supplement to Anton Standrik's seventh edition on exponential first-passage percolation on the square lattice. The package contains a separate proof of the probability guarantee and its arithmetic witnesses. The additional application to the numerical time constant uses the main v7 proof.

## Statement

Choose any set S of at most 41 positive integer distances **before** observing the environment. With probability at least 0.99999 all the original bounds at positive integer distances and at nonnegative real times hold, and an additional test applies at each distance in S. On this event one can choose any of the listed observations after seeing the weights. The event may depend on S. This statement supplies neither coverage conditional on the choice nor one event for every possible choice of S.

The model has one independent Exp(1) weight per undirected nearest-neighbor edge. A walk pays the same weight at each traversal. Lₙ is the first time to line x=n and Tₙ is the time to (n,0). D(t) is the largest reached nonnegative axial coordinate and R(t) the largest reached horizontal coordinate on any row.

At a prespecified distance, set z = log(2²⁴), x = log(8n)+z and M = (√(nu)+√log(8n))² + (n mod 2), with fixed rates 0 < m ≤ μ ≤ u. The additional lower threshold is nm exp(−√(2x/(nm))−x/(nm)) and the upper one is M+√(2Mz)+z. Intersect the intervals by taking the larger lower threshold and the smaller upper threshold. This retains the original bounds even at short distances. A finite modification preserves the limiting rates of the original convergent envelopes. Inversion uses the maximum reached index of each deterministic envelope. It does not require the thresholds to increase in n.

## Accounting for the probability

Let δ = 10⁻⁵ and ε = 2⁻²⁴. The original allowances sum to δ/2 for n ≥ 2. At distance one the original lower threshold is at most 2⁻²⁷. A path must leave the origin using one of its four edges. The probability that the minimum of these four weights is at most 2⁻²⁷ is at most ε/2. The point bound at n=1 follows from E T₁ ≤ 1 and costs at most ε. Each of the 41 prespecified distances adds at most 2ε. The resulting bound is δ/2 + 167/2²⁵ < δ.

The proof first spends that error on the two times and then applies the pathwise results on a set of full measure. In particular the first line time is attained, and reaching an axial site gives only a lower bound on D(t). An axis can have holes. An upper bound q for R(t) is certified by excluding line q+1 with a strictly positive time margin. The concrete witnesses use 0.01.

## Application using the v7 rates

For the following simultaneous intervals use m = 40169171120966/10¹⁴ and u = 10¹⁷/244709069338783178, the original rates of Theorem 1.

| n or t | a ≤ Lₙ ≤ Tₙ ≤ b | p ≤ D(t) ≤ R(t) ≤ q |
|---:|---:|---:|
| 1,000 | 263 – 690 | 1,594 – 3,126 |
| 10,000 | 3,545 – 4,933 | 21,440 – 26,857 |
| 100,000 | 38,611 – 43,573 | 234,452 – 255,239 |
| 1,000,000 | 396,579 – 417,489 | 2,413,028 – 2,509,916 |
| 10,000,000 | 4,000,188 – 4,115,452 | 24,358,762 – 24,961,367 |
| 100,000,000 | 40,114,550 – 40,959,676 | 244,341,664 – 249,164,393 |

The 18 different distances are the six n values and six pairs p and q+1. Any further 23 positive integer distances can be added in advance. The one-distance result in Theorem 2 has a different coverage statement.

## Verification scope

* [MarkOrigin7](sources/MarkOrigin7.lean), [MarkBudget7](sources/MarkBudget7.lean) and [MarkClock7](sources/MarkClock7.lean) give the improved first-distance estimate, simultaneous bound and real-time inversion. `Scheduled7.without_inputs` uses the unconditional elementary rate bracket. The number 41 is a sufficient count.
* [Landmark7](sources/Landmark7.lean) gives the table under two explicit rate hypotheses. The fresh replay covers this 117-module dependency closure, including 18 arithmetic tests. It does not import either large table for μ.
* [StatementMarks](checks/StatementMarks.lean) writes the model, thresholds and numerical events independently. [AllRates7](checks/AllRates7.lean) takes both rates equal to μ in the proof and applies monotonicity to get one event for all valid brackets. These auxiliary modules are checked against their imports.
* [UseMarks](checks/UseMarks.lean) is the application without numerical assumptions. It imports `ArticleV7` in addition to the two auxiliary modules. This step requires the separate article package. The application uses 103 common source modules with identical object files. The application has an import-relative check outside the 117-module replay.
* [Graph](record/checks/graph.json) and [trace](record/checks/proof.tsv) distinguish proof-body links from type-only and structural links. The numerical tests and the four-edge estimate must occur on the proof paths. The reference record stores the logs and hashes needed for an offline inspection. These are internal verification results.

## Reproducibility

Use Python 3.12 and a POSIX shell. The following commands need no network and no Lean installation.

~~~sh
python3.12 -IB -S verify.py
python3.12 -IB -S data/landmarks.py | cmp - data/witnesses.json
python3.12 -IB -S data/check.py --compare | cmp - data/comparison.json
python3.12 -IB -S data/make_rows.py | cmp - sources/MarkRows7.lean
~~~

The comparison program checks 18 exact witnesses and rejects 66 deliberate changes. In `witnesses.json`, z means the rational upper approximation 24·0.6931471808. The proof uses the exact logarithm.

A new kernel replay needs Lean 4.33.1 at commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` and a built Lake project containing the nine pinned revisions in `lake-manifest.json`. Use new directories outside this package. Prepare and verify the sources before importing them.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/pinned-lake-project
SOURCE=/absolute/path/to/new-landmark-sources
WORK=/absolute/path/to/new-landmark-build
AUDIT=/absolute/path/to/new-landmark-review
python3.12 -IB -S verify.py prepare "$SOURCE"
python3.12 -IB -S "$SOURCE/check.py" "$WORK" --portable
python3.12 -IB -S review.py "$SOURCE" "$WORK" "$AUDIT" --portable
~~~

The middle command starts from empty output directories and runs `leanchecker -v --fresh Landmark7`. The author run took 566.894 seconds for that replay, separately from 1,000 seconds between clean build start and replay start. Elapsed times depend on hardware and competing jobs. Portable mode checks the toolchain revision and source dependencies while recording local hashes. Exact mode additionally requires the original tool and dependency binaries.

For the unconditional numerical application, also verify the main v7 package in its own directory using the same toolchain. Rerun the last command with `--main "$ARTICLE_WORK"` pointing at its work tree, which contains `src` and `obj`. The reader checks the shared object files and the application module. Use the main package to verify the two rate proofs themselves.

See [attribution and source provenance](rebuild/ATTRIBUTION.md). No external peer review of this supplement is claimed.
