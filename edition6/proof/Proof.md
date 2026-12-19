# Reading the proof

The mathematical index uses file stems for modules and qualified names for statements. Open **ArticleV6.lean** for the statements. A number in an earlier file can be a weaker corollary, an intermediate reduction, or an unused definition. Follow the body of the named theorem to see what it actually uses.

## One model

1. [AxisIndependent](src/AxisIndependent.lean) defines the nearest-neighbor graph on $\mathbb Z^2$, its unordered edge set, product measure, and all finite walks. It imports only Mathlib. Repeated traversals have repeated charges but use the original coordinate each time.
2. [AxisBounds](src/AxisBounds.lean) compares the sums on all real fields and identifies the probability law. The simultaneous transfer of line and point is `IndependentAxis.pair`. The limit and integrability facts come from `IndependentAxis.limits`.
3. The upper comparison uses a different labeling of bonds. `Match839.identify` applied to `SquareAudit.limit` identifies its time constant with `EdenAxis.mu`. Earlier method numbers in module names do not select a numerical input.
4. `EdenSix.axial` includes the reciprocal speed. `EdenSix.common` includes the two-sided interval, passage-time limits, deterministic rectangle limit, error bound and finite windows. Both specify the same unique constant. The controls in [MeaningV6](checks/MeaningV6.lean) demonstrate that uniqueness does not follow from the numerical inequalities in isolation.

### Passage times and the furthest reached axial site

The separate audit consumer [CheckSites](checks/CheckSites.lean) proves that the infimum of the positive-index mean prices equals EdenAxis.mu. It also treats the inverse observable. Let N(t) be the largest nonnegative axial index reached by t. Positive linear growth of passage times makes every sublevel set finite and makes N(t) tend to infinity. Once the set is nonempty, the time to N(t) is at most t, while the time to N(t)+1 exceeds t. Squeezing the quotient shows that N(t)/t tends to the reciprocal of the time constant, even if some farther sites are reached before closer ones. This claim concerns points on the axis. It makes no assertion about the furthest horizontal coordinate at any height. The audit elaborates this file separately from the main ArticleV6 replay.

## Lower certificate

A crossing of a finite wall is faster if some sites are filled without charge. The key is to account for the physical arrows available at every retained gap, including the ends. The lower proof works with times. Its potential bounds the rate of progress from above.

| Step | Lean locations | Mathematical role |
| --- | --- | --- |
| Geometry | TriGeometry, TriAllowed, TriArrows, TriDegree, TriRate | A filled site must be no farther than its own leader. Count ordered arrivals with multiplicities. |
| Price | TriMachine, TrData, TrGlue, TrCurrent, TriCrossing | Four auxiliary marks, cut identity and the drift-to-crossing comparison. |
| Cancellation | TriExternal, TriTelescope, TrCashLaw, GainShift | The first price omits the row just before the cut. The two prices telescope three positions apart. |
| Coverage | TriClipSixteen, TriClipBend, TriClipCover, TriClipFinite, TriEndFinal | Equal heights, large gaps, absent rows and the one-sided terminal tests. |
| Rounding | SepDefect, SepScale, SepFitted, TriRawVerified, TriRawFitBridge | A signed rounded contact, lost mass, gain credits and pointwise connection to the real operators. |
| Finite signs | S6Checks, S6Tag, SepLedger, SepRight, SepFinish | The comparison at allowance 1024 with denominator $2^{61}$ and mass scale $2^{60}$. |
| Assembly | SepClose*, SepSector00 through SepSector16, SepLower | All admissible central cases and the two alternatives for a required donor. |
| Initial price | TriPolyTransfer, TriLazyStep, TriLazyTime, TriLazyPhysical, TriLazyLower | Replace a step at spatial scale seven by 172 lazy steps with a harmonic correction. |
| Conclusion | [V6Lower](src/V6Lower.lean) | `EdenSix.covered` proves the final window premise. `EdenSix.lower` supplies the new endpoint. |

The case key is the two-digit gap $d$ followed by the two masks $m,n$. Order them only at $d=0$. At $d=16$ use $m=0$. There are 144 keys. A rectangle appends one further digit for the exterior choice, giving 147 in total. For example, at key 0012 the two choices are both required. Look up `EdenTri.GridFee.done0012` and follow its path to the two `complete` proofs and to the fitted contact of that same key. The two blocks need not be disjoint.

The active comparison uses 11741 vectors in the selector trees. The argument covers 55471176192 distinct canonical pairs. The larger rectangle count of 56612972256 includes repetitions and extra positions. Neither count is the number of dot products. See [the separate audit](controls/signcheck/README.md) for the exact distinction. Previously used functions and values such as the experimental allowance 100000 are outside this numerical route. The actual figure is tested directly by `EdenSix.Spot.paid_literals`.

## Upper certificate

The record retains a subset of actual reached sites, at most five per row. The comparison with a fixed target applies the disjoint strict-improvement events for a capped passage time. At most $20w$ arrows are available at width $w$ and at most ten can increase it. A penalty $bw$ leaves the positive drift margin $b$ at speed $v-11b$. W6Barrier, W6Symmetric and W6ClockBridge take this estimate to the prescribed axial point, using the two reflections on the original field.

The mask indices 0 through 10 correspond in order to vacancy masks 8, 9, 10, 11, 12, 13, 14, 15, 0, 4 and 6. Each exterior of a physical contact is the blank or the output of its nearest row. A raw entry can be negative. The separate [CheckRaw](checks/CheckRaw.lean) test identifies a negative entry using a 512-bit digit extracted from a proved packet. The original oriented payments $M_0,M_L,M_R$ are zero in the proof of the signs. Both additional currents remain. The contribution of the auxiliary skew can survive a separated pair. W6RimReal gives two legal histories with opposite signs.

* **Physical to finite.** W6Uncharged proves `Marked1184.upper_of_base` under `Signed1184.BaseSigns`. W6Codes, W6Projection and W6Distribution cover all exterior messages. An omitted high coordinate contributes zero without renormalization. W6BaseSheet, W6Quick and W6Canonical connect the mathematical matrices to the executable tests.
* **All 2486 triples.** The 681 numerical W6Grid leaves cover every gap 0 through 20 and every allowed pair of indices. Only the equal-height case has ordered indices. W6GridChecks collects the comparisons. The longer lower matrix must charge the maximum over the entire clipped prefix.
* **Shared signs.** 455 triples have a direct comparison with zero. For the remaining 2031 triples, X6Proof000 through X6Proof170 check 171 shared matrices with directed integer rounding. X6Full and X6Route convert all these checks into one comparison. The 11732599498334 possible input pairs include coinciding codes. No loop over that entire Cartesian product is assumed.
* **Conclusion.** [X6Upper](src/X6Upper.lean) supplies `EdenUpper1184.all_signs` to the geometric theorem. The denominator 244506386786418781 is the sum of the two weighted shift numerators. Its reciprocal time price uses numerator $10^{17}$.

## Finite events and approximation

[BandUnit](src/BandUnit.lean) compares the unrestricted cost for one neighboring pair with the best of three routes on seven distinct edges. The expectation of that comparison is $65/81$. BandStep averages bottom and top endpoint charges. BandRoute and BandCharge apply the moment inequality to the infimum of whole route costs for a fixed sequence of interval indices. The segment charges can be negative and the path families can overlap. The proof never multiplies probabilities of successive crossings. BandLimit and BandSummary sum over all integer displacements and bound the mean.

For the early side use BandFirst with the point source fixed. The cutoff $gJ\ge n+g$ accounts for the negative indices. BandJoint and BandMillion supply both marginals, all eight tail estimates, and the joint line and point events on one field. The older windows are retained as separate statements.

Theorem 3 uses the full rational recursion, counting boundary bonds separately even for a common new endpoint. See EdenRect.correct, EdenRect.effective, and the [final transfer](src/V6Axial.lean). Its effective convergence is a different assertion from any conjecture about optimizing the two fixed wall certificates.

## Formal and computational scope

The proof uses the actual integers checked by Lean. Search code and C++ controls are not imported. A control that changes a coefficient should fail the corresponding inequality. A changed comparison may require a different argument even when the final number stays fixed.

The [reader](viewer/README.md) follows explicit references in declaration values as well as the full trace with types and structural references. It records syntactic use, which can include implicit arguments. Its paths are an aid to navigation. Logical validity comes from the Lean checker on the chosen model.
