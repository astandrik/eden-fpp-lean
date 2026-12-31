# One event for all positive distances in exponential first-passage percolation

This is the self-contained small proof for the distance and selection part of the seventh edition. It is a local research package. Anton Standrik directed the work, with assistance from OpenAI Codex and OpenResearch.

## Statement

[ChoiceTheorem7.lean](sources/ChoiceTheorem7.lean) proves `V7Choice.all_distances`. On the square lattice, assign one independent rate-one exponential time to each **undirected** nearest-neighbor edge. Write Lₙ for the time from the origin to the line x = n and Tₙ for the time to (n,0). The measure, the two observables and the walk cost are in [AxisIndependent.lean](sources/AxisIndependent.lean). Reversing or repeating an edge uses its original weight.

* There is a unique positive deterministic constant μ. It equals the infimum of E[Tₙ]/n over the positive integers. Both Lₙ/n and Tₙ/n tend to it almost surely and in mean absolute deviation.
* With probability one there is a finite C > 0 such that μn − C√(n log(8n)) ≤ Lₙ ≤ Tₙ ≤ μn + C√(n log(8n)) at every n ≥ 1.
* For each δ > 0 one measurable event of probability at least 1 − δ gives Aₙ ≤ Lₙ ≤ Tₙ ≤ Bₙ for every positive n. The result quantifies over **all measurable rules** choosing n from this same field. Hence the distance can be chosen after observing the weights. The guarantee is unconditional. Conditioning on the value selected can change the probability.

For the last claim, the lower time applies to every vertex on the line. The upper time concerns the axial vertex. The proof reduces the event for all rules to a countable intersection by testing constant choices. See [ChosenDistance7.lean](sources/ChosenDistance7.lean).

## Thresholds

Put d = min(δ,1), y = log(2n(n+1)/d), x = y + log(8n). Let Uₙ be the rational mean cost from the origin to (2n,0) in [−n,3n] × [−n,n], divided by 2n. Define

    m = max(log(2)/20, Uₙ − √(2 log(8n)/n))
    u = min(1,Uₙ)
    M = (√(nu) + √log(8n))² + (n mod 2)
    Aₙ = n m exp(−√(2x/(nm)) − x/(nm))
    Bₙ = M + √(2My) + y.

Both normalized thresholds tend to μ. The rational computation of Uₙ is finite, but can be expensive. [Equation21.lean](sources/Equation21.lean) links these displayed expressions to the internal rescalings for every positive integer n.

The result requires neither of the large numerical certificates. A few modules also contain conditional comparisons for fixed rates. The actual dependency trace of the two selection theorems excludes those rates. [StatementChoice.lean](checks/StatementChoice.lean) spells out the graph, product law, walk recurrence, thresholds, quantifiers and limits independently. No part of this archive is external scientific peer review.

## Reproduce

Use Python 3.12 and POSIX. Run from the extracted directory. The first command checks the saved record. It does not invoke Lean.

~~~sh
python3.12 -IB -S verify.py
~~~

For a fresh build use an existing Lean 4.33.1 toolchain at commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` and an existing built Lake project with the nine revisions in [lake-manifest.json](lake-manifest.json). Choose new absolute directories OUT and WORK.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-project
OUT=/absolute/path/to/choice-sources
WORK=/absolute/path/to/choice-build
python3.12 -IB -S verify.py prepare "$OUT"
python3.12 -IB -S "$OUT/check.py" "$WORK" --portable
~~~

The final command checks the rewritten files, builds the 109 modules, validates the axiom reports and runs the stock `leanchecker -v --fresh ChoiceTheorem7`. With the identical original compiler and dependency binaries omit `--portable`. In that case EDEN_PREBUILT may point to the directory of prebuilt package libraries in place of EDEN_PROJECT. No installation or network access is involved. Repeating the command with a finished WORK checks the recorded run. An empty WORK requests another run.

For the two extra audits use the new objects first in LEAN_PATH followed by those same library paths. Invoke Lean on [StatementChoice.lean](checks/StatementChoice.lean) and [TraceChoice.lean](checks/TraceChoice.lean) in a writable copy of checks/. TraceChoice writes proof.tsv. Its lookup list is owned.txt. The corresponding reference outputs are in record/. See [sources and notices](rebuild/ATTRIBUTION.md).
