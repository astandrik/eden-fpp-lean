# Independent controls

Work from the `proof` directory next to [verify.py](../verify.py). Small controls require only Python 3.12 and its standard library. The original archive for source reconstruction is required for the last command only.

~~~sh
set -eu
python3.12 -IB -S controls/scalars.py
python3.12 -IB -S controls/bands.py
python3.12 -IB -S controls/lazycheck.py src
python3.12 -IB -S controls/cuts.py src
python3.12 -IB -S controls/front.py "$WORK/src"
~~~

* **scalars.py** checks the two speed sums, logarithmic bounds, exact final inequalities, size of the code space and relative reduction of the interval from version 5. The next unit of $10^{-12}$ at the lower endpoint fails the particular first scalar test with all parameters fixed, even using the upper logarithm estimate. This does not bound the true constant from above. A tiny rectangle computation also demonstrates that merging boundary edges with a common destination changes the answer.
* **bands.py** checks the neighbor mean estimate, the contradiction used for the upper mean, both early and late prices in all four rows of Table 2 and the sums of the failure probabilities. It uses the actual denominator of each probability and rounds the lower bound on the late logarithm down to a multiple of $10^{-13}$.
* **lazycheck.py** reads [TrData](../src/TrData.lean) to check the symmetric increment and direct iteration on small walls. In particular it checks a case where comparison solely by variance would fail. The theorem for arbitrary widths is proved in Lean.
* **cuts.py** independently evaluates all 126048 instances of the one-insertion inequality, checks the two geometric continuations, and compares the skipped-row cut with an ordinary cut on three flat rows. The latter would give a different charge. [CheckCut.lean](../checks/CheckCut.lean) proves the strict difference for every three-row constant word and tests the leader condition. It also checks the leader restriction using rows of heights 1, 0, 1 and tests the need for a sufficient cutoff in the tail summation.
* **front.py** parses the selected Lean integer arrays, computes the real contact in rational arithmetic and sums the actual increments on a reachable one-row example. Both births matter. The two auxiliary values at gap 19 have opposite signs. A raw atom pair has a negative price, while applying the exterior operators first gives a positive price. [CheckRaw.lean](../checks/CheckRaw.lean) verifies that raw negative coefficient and a clipped-prefix example in the kernel.

## Full signed dot products for the lower calculation

[signcheck](signcheck/README.md) requires a compatible C++17 compiler with signed 128-bit integers. The checker reads 761 of the numerical Lean sources directly. It needs no planner or compiled object files. From `proof` run

~~~sh
python3.12 -IB -S controls/signcheck/check.py src \
  --controls --include-inactive \
  --expected-sources 241143880e253d7d72e39ebec4fd761273f987f64a707db8b1f1f85213cbf1e4 \
  --output controls/signcheck/report.json
~~~

The existing report is compared byte for byte. The same calculation with `--sanitize` enables the compiler's undefined-behavior checks. `--sample` is a smaller diagnostic only. See the linked instructions for its distinct options. The 997621644 active comparisons are the left inequalities, right bounds and two payment inequalities. The two choices of donor are allowed to overlap. Negative values outside the masks have no bearing on the claimed signs.

## Upper projection tree

[projection.py](projection.py) follows the actual joins from all 171 classes to 3724 terminal proofs. Its first pass reads 764 source files. The graph pass additionally requires each terminal proof to be reachable through declaration values from the upper theorem. The audit runs both, including changes to branch references and edge labels. See [PROJECTIONS.md](PROJECTIONS.md) for the separate commands.

## Additional upper calculation

The companion `eden-1184-integer-r2.zip` includes a separate implementation, data and instructions for both variants of the upper certificate. For an additional run with Clang and UndefinedBehaviorSanitizer, give [upper_sanitize.py](upper_sanitize.py) the separate archive and an unused directory outside the extraction. The reference run used Apple Clang 17. The compiler must support the specified C++20 and instrumentation flags.

~~~sh
python3.12 -IB -S controls/upper_sanitize.py /path/to/eden-1184-integer-r2.zip /new/absolute/directory
~~~

The script preserves and checks every original archive member. It builds instrumented libraries and runs the same numerical stages. The original archive's inspection code must accept both full signatures. The optional pass examines the exercised C++ operations and cannot establish that every implementation on every machine is free from undefined behavior.

Neither variant of that diagnostic can produce a Lean object. Use the new raw-to-projected proof and the complete `ArticleV6` replay to verify the formal result.
