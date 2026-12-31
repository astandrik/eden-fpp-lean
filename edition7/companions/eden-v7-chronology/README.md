# One simultaneous bound in distance and time

Anton Standrik directed this project with assistance from OpenAI Codex. OpenResearch supplied independent internal checks. This is a local mathematical proof package, with no claim of external peer review.

## What it proves

Start at the origin of the square lattice with independent rate-one exponential weights on its **undirected** nearest-neighbor edges. A vertex is reached at time t if some finite walk to it costs at most t. Each traversal adds the same weight of that edge, including reverse traversals.

* Lₙ is the time to the vertical line at n. Tₙ is the time to (n,0).
* D(t) is the largest nonnegative horizontal coordinate reached on the axis. The walk may leave the axis.
* R(t) is the largest horizontal coordinate reached in any row.

[Chronology7.lean](sources/Chronology7.lean) proves `V7Front.complete`. The two times divided by n converge almost surely to the same unique positive deterministic μ, the infimum of the normalized mean point times. Both spatial maxima divided by time converge almost surely to 1/μ. One probability-one event gives finite cost balls and strictly increasing line times. At every nonnegative time the maxima exist. The axis may have holes. [Detour7.lean](sources/Detour7.lean) gives positive deterministic weights with T₁ ≥ 5 and T₂ ≤ 4.

### Quantifiers

For each 0 < δ ≤ 1 there is **one measurable event** of probability at least 1 − δ. On this event the following inequalities hold simultaneously for every integer n ≥ 1 and every real t ≥ 0.

    Aₙ ≤ Lₙ ≤ Tₙ ≤ Bₙ
    I(B,t) ≤ D(t) ≤ R(t) ≤ I(A,t)

Here I(H,t) is the largest element of {0} ∪ {n ≥ 1 | Hₙ ≤ t}. The sets are bounded. Both I(B,t)/t and I(A,t)/t converge to 1/μ. An observed field may determine n and t. The conclusion does not assert coverage conditional on their selected values.

For these results the rates are elementary. The proof needs neither numerical certificate from the article. The point and line times are attained on the common event. Each positive abscissa up to R(t) is reached somewhere. This last property follows from crossing the intermediate lines. It gives the following simpler check for any m,n ≥ 1.

    Bₘ ≤ t < Aₙ   implies   m ≤ D(t) ≤ R(t) ≤ n − 1.

The right inequality on t must be strict. Both lower and upper thresholds are evaluated **at the given distance**. The proof does not assume monotonicity of either threshold sequence.

### Formula

For n ≥ 1 let Uₙ be the expected cost to (2n,0) within [−n,3n] × [−n,n], divided by 2n. It has a finite rational recursion whose cost grows with n. Put

    y = log(2n(n+1)/δ)
    x = y + log(8n)
    m = max(log(2)/20, Uₙ − √(2 log(8n)/n))
    u = min(1,Uₙ)
    M = (√(nu) + √log(8n))² + (n mod 2)
    Aₙ = n m exp(−√(2x/(nm)) − x/(nm))
    Bₙ = M + √(2My) + y.

The functions in [Equation21.lean](sources/Equation21.lean) clamp δ at one. [Shared7.lean](sources/Shared7.lean) compares these thresholds with those obtained by keeping the starting rates fixed. [ChoiceTheorem7.lean](sources/ChoiceTheorem7.lean) additionally supplies the two L¹ limits and the statement for measurable distance rules.

[StatementClock.lean](checks/StatementClock.lean) spells out the model, the costs, thresholds, maxima and probability quantifiers independently of the named definitions. The trace follows references in actual Lean definitions and proof terms. It includes separate roots for the deterministic counterexample and the earlier selection theorem. Of the 1,266 local declarations reached by all seven roots, the main result uses 1,245 through body references. The proof code contains some fixed-rate helper declarations. The main result has no dependency on their numerical rates.

## Reproduce

Use Python 3.12 and POSIX. Run from the extracted directory. The first command checks the saved record. It does not invoke Lean.

~~~sh
python3.12 -IB -S verify.py
~~~

For a fresh build use an existing Lean 4.33.1 toolchain at commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` and an existing built Lake project with the nine revisions in [lake-manifest.json](lake-manifest.json). Choose new absolute directories OUT and WORK.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-project
OUT=/absolute/path/to/clock-sources
WORK=/absolute/path/to/clock-build
python3.12 -IB -S verify.py prepare "$OUT"
python3.12 -IB -S "$OUT/check.py" "$WORK" --portable
~~~

The final command checks the rewritten files, builds the 117 modules, validates the axiom reports and runs the stock `leanchecker -v --fresh Chronology7`. With the identical original compiler and dependency binaries omit `--portable`. In that case EDEN_PREBUILT may point to the directory of prebuilt package libraries in place of EDEN_PROJECT. No installation or network access is involved. Repeating the command with a finished WORK checks the recorded run. An empty WORK requests another run.

For the two extra audits use the new objects first in LEAN_PATH followed by those same library paths. Invoke Lean on [StatementClock.lean](checks/StatementClock.lean) and [TraceClock.lean](checks/TraceClock.lean) in a writable copy of checks/. TraceClock writes proof.tsv. Its lookup list is owned.txt. The corresponding reference outputs are in record/. See [sources and notices](rebuild/ATTRIBUTION.md).
