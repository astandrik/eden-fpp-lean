# Which claims are formalized in draft 5?

## What is proved

The main result of the Harris extension is in [HarrisJoint.lean](lean/HarrisJoint.lean).
The proof uses the independent edge variables of a **single** undirected lattice.
It does not assume the conclusion of the Harris inequality, independence of passage
times, or the inequality between line and point times.

The lattice model uses one horizontal and one vertical edge at each integer vertex.
An edge traversed in either direction has the same index. `Trail` starts at the
origin and adds a fresh undirected bond in any of four directions. `passage` takes
the infimum over sums on these finite edge sets. A trail can revisit a vertex.
With nonnegative weights, removing a loop cannot increase its cost, so the infimum
agrees with the simple-path convention. The family for the line is the union over
all possible terminal heights. A finite eastward trail witnesses nonemptiness.

| Declaration in EdenHarris | Content |
| --- | --- |
| `one_coordinate`, `Associated.prod`, `finite_product` | Positive covariance for measurable increasing functions into [0,1] under a finite product of arbitrary real probability laws. The proof integrates the product of two differences and applies Fubini. |
| `finite_events` | Uses Mathlib's `iIndepFun` to derive the finite product law. |
| `late_eq`, `antitone_events`, `late_harris` | A closed late event is an intersection of upper events, over the increasing collection of finite edge sets. Continuity from above yields the unbounded-domain inequality. |
| `point_subset`, `point_nonempty`, `square_joint` | The geometry gives L ≤ T. The joint estimate holds for general thresholds on the lattice. |
| `arithmetic`, `million` | Exact multiplication and subtraction with the outward tail bounds, followed by downward rounding to 12 places. |
| `both_marginals` | The two displayed one-variable intervals, conditional on their three scalar tail bounds. |
| `guarded_transfer` | Conditional comparison of two spaces from domination on the static space, identical distribution of the chosen cost, and integrability of its truncated exponential on the second space. |

## Statements for draft 5

For measured independent nonnegative weights on this lattice,
`EdenHarris.million` takes these three scalar tail bounds in trillionths.

- P(L ≤ 384326) ≤ 17615828 / 10¹²
- P(L ≥ 435810) ≤ 1253343628 / 10¹²
- P(T ≥ 439165) ≤ 3660463391 / 10¹²

It proves joint coverage at least 995073164971 / 10¹². The union-only
baseline in `EdenRanges.simultaneous` gives 995068577153 / 10¹².
The two individual intervals use the same early estimate and late
estimates 4942221280 and 4959512103 in trillionths at 435712 and 439102.

[Draft.lean](lean/Draft.lean) gives a second entry point that includes
the numerical exponential bounds. In `EdenDraft.coverage` the assumptions
are the early comparison (1) at 384326, the two log-moment envelopes (2)
and the two point envelopes (5) with outward constants. These are inequalities
for the actual passage variables. The conclusions are the first three
probability rows in the README. `EdenDraft.previous_event` checks the
comparison at the old thresholds. `EdenDraft.mean` needs the lower bound,
subadditivity, the entropy comparison and the three stated log enclosures.

[ExpChecks.lean](lean/ExpChecks.lean) bounds ten negative exponentials
by raising a 16-term Taylor lower bound at x/64 to the 64th power and
taking the reciprocal. [Ranges.lean](lean/Ranges.lean) assembles the
rounded enclosures. `EdenRational.theta_bound` uses 15 positive terms
of the log series. `EdenRational.interval` needs convergence, ordering,
the early envelope and a reflected-block expectation comparison.
`EdenDraft.margins` checks the arithmetic of the final scanner outputs,
without computing the underlying arrays in Lean.

[Plane.lean](lean/Plane.lean) proves that a common change of frame and the
support inclusion yield a planar realization of each permitted move.
This covers the deterministic geometry in Section 5. The graph enumerator
and checker still have to establish the inclusion and verify the rates.
The proof of association, the passage-time ordering and the rational
implications are formalized. The large scans, Burnside count, clock
coupling, strip certificate, tensorization and derivation of the analytic
inputs require the text and the non-Lean checkers. The full result is
partially formalized.

[CheckPlane.lean](lean/CheckPlane.lean), [CheckDraft.lean](lean/CheckDraft.lean)
and [CheckHarris.lean](lean/CheckHarris.lean) include ten explicit type checks. All selected modules are replayed
with Lean's kernel in addition to the declaration audit.
