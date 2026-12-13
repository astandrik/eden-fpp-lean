# Rate schedule and finite-distance calculation

The model is undirected first-passage percolation on the square lattice
with independent Exp(1) bond weights. Use one mean bond time as the unit.

## Lower bound

The [proposal code](evidence/eden-fpp-time-constant-z2/astandrik-8/run.py)
uses different rates at different stages. The functions `fine`,
`correction` and `lower_bound` specify the following schedule.

| Stage | Rate or search path |
| --- | --- |
| Six rows, depths 11, 12 and 13 | (STAGE + 15000000)/10¹¹, then 1.3787 to 1.3781, then 1.37815 to 1.37796 |
| Seven-row correction | 1.3741 |
| Eight-row correction | 1.373 |
| Nine-row correction | 1.37288 |
| Ten-row precursor | 1.372855 |
| Ten-row refinement and original final test | 1.37285 |
| New independent integer scan | 1.3728496 |

At each correction the previous envelopes are evaluated at its own rate.
For the original test the code recomputes all four incoming transfers at
1.37285, refines the last pair with 56 iterations and quantizes it. The
separate C++ audit reads the ten final arrays g₆, f₆, …, g₁₀, f₁₀.
Check their ten hashes in `extensions/rational/audit.json`. Keeping
the arrays fixed, recompute *all* signed transfers and infinite-gap
tests at c = 13728496 / 10⁷. No residual from the proposal stage is reused.
The signed tables preclude an assumption of monotonicity in c. The binary
probes only suggest rates to check.

The counts and maxima in Table 1 come from this second calculation.
The ten-row maxima are −529 and −2241. With q = 59/100, let T be
the integer (100−59)H∞ and h the negative allowance from Section 3.
For the final gap L = 13 the cleared tail is

    T·100^13 + 2h·59^14 = −511600729062624591451894339882608,

using T = −5142185 and h = 211336. Its upward-rounded bound after division
by 41·100^13 is −124780. The linear positivity margin is 10813541997.
At width seven the signed correction matters even though T is negative.
The adjacent probe 13728495 / 10⁷ fails the equal-maxima test at +1032.
This is no optimality claim. The conditional implication to the time
constant uses the drift proof in Sections 2–4.

For θ = log(100/59), sum 32 positive terms of 2 atanh(41/159).
The omitted part lies between zero and 2u^65/(65(1−u²)), u = 41/159.
Both endpoint floors at scale 10¹⁰ for θ/c equal 3843339737.
Lean also proves θ > 0.527632742082371917 from 15 terms.

## Upper and finite-distance inputs

The ninth unweighted sweep on 13 rows gives 434953314 / 10⁹.
The difference between its seed and least eligible input price is
(932917161 − 358030261) / 10⁹. For the exponential envelope, use
η = 0.014 and the distinct tilted parameters

    b* = 0.436660776, seed = 0.941147788, minimum = 0.359267302.

The one-ring recursion for tilted prices uses (d−η)W ≥ S + Σ Cₑ,
with S = 10⁹. Multiplying by η and adding dS gives the required bound
for the price S + ηW. The ratio test is on all 25,010,344 eligible starts.
The exported graph is the same for all tilts and the mean calculation.

Start in the center of the left column of the 5 by 3 rectangle and stop
at the first complete horizontal row. At each step the number of oriented
arrows into a vacant site is its multiplicity. For a state with d outgoing
arrows the moment propagates with factor 1/(d−η) for each arrow, and
the waiting time has mean 1/d. The forward calculation and the separate
backward recursion visit 2,863 masks. In (2) this gives

    Q(j) = log Mη + log[(1+η·0.941147788)/(1+η·0.359267302)]
           + (j−4) log(1+η·0.436660776).

Use m = 499998 and n = 1000000. Outward bounds are
Q(m) ≤ 3047.325493850366 and Q(n) ≤ 6094.658059602953.
See [STRIP.md](STRIP.md) for the finite graphs, the generator and the
strip price test with D = 4.773376 and b = 0.535262.

On the static graph select the pair minimizing the two side costs plus
k times their height difference in absolute value, breaking ties in a
fixed order. Concatenation gives T ≤ S for the selected cost S including
the actual strip crossing. Transfer S in law using the complete side
vectors and an independent strip. Split on the two policy events only
on the clock space. The left-side vector p in Section 8 is unconditional.
For the entropy inequality cap the minimum with a fixed constant option
before applying tensorization. The limit uses monotone convergence at
positive arguments and domination by one at negative arguments.

In (5) take H = 569100, t₀ = 218700, s = 0.00737 and t = s/(1−s).
Then β = 277936400/424793231 and h = 512097817/106198307750.
Use ℓ ≤ 0.00483375396847501549 and log(1+Htbℓ/h) ≤ 7.726729116601408.
The following upper bounds are in trillionths.

| Tail | Threshold | Numerator |
| --- | ---: | ---: |
| early line | 384326 | 17615828 |
| late line | 435712 | 4942221280 |
| late point | 439102 | 4959512103 |
| late line | 435810 | 1253343628 |
| late point | 439165 | 3660463391 |
| early line | 384327 | 69522288 |
| late line | 436705 | 4533 |
| late point | 440098 | 41727583 |
| late line | 436800 | 1199 |
| late point | 440165 | 30492937 |

The first five rows enter the main intervals. The remaining rows compare
like thresholds with draft 3. Harris applies to the two increasing late
events on the same static weights. With early and late failure bounds
a, b₁, b₂, subtract a from (1−b₁)(1−b₂). At the main joint thresholds
the result is 0.995073164971466637122548. At the old joint thresholds it
rounds down to 0.999899983576, as does the direct union bound there.

## Mean and numerical checks

For the mean use H = 571900, t₀ = 218910, z = 0.00544, a = 217477.02.
For the negative moment the relative lost mass is below 0.00043.
For the last quotient in Section 9 the three log enclosures in Lean are

    log(1+z) ≥ 0.005425256645064593
    log(1+Hzb) ≤ 7.418344601410366
    log(100000/99957) ≤ 0.000430092476511.

The mean upper bound is 437508.362247 after rounding up. The program
`finite.py` uses fractions, alternating log bounds near one and positive
exponential Taylor polynomials with a geometric remainder. It checks all
printed enclosures. The independent `crosscheck.py` uses a series for
−log(1−v), an alternating exponential series after scaling, and exact
outward rounding. See [HARRIS.md](HARRIS.md) for the remaining hypotheses.
