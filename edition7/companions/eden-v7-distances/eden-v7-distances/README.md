# Exponential first-passage percolation at all positive distances

Local research package for the seventh edition, 27 December 2026. Anton Standrik directed the project. OpenAI Codex assisted with the proofs, software and writing. This package contains a self-contained mathematical subresult of the ongoing work. It does not assume or certify the proposed numerical endpoints of the seventh edition.

## What the theorem says

On the unoriented nearest-neighbour edges of the square lattice put independent rate-one exponential passage times. Write Lₙ for the time from the origin to the line x = n and Tₙ for the time to the point (n,0). The two observations are functions of the same field.

[EdenDistance.uniform_theorem](sources/DistanceTheorem.lean) proves existence and uniqueness of a deterministic positive number μ. Both Lₙ/n and Tₙ/n tend to μ almost surely and in mean absolute deviation. For every δ > 0 there are explicit deterministic Aₙ > 0 and Bₙ with

    P( for every integer n ≥ 1, Aₙ ≤ Lₙ ≤ Tₙ ≤ Bₙ ) ≥ 1 − δ.

Both Aₙ/n and Bₙ/n converge to μ. Almost surely one finite positive C bounds Lₙ from below by μn − C√(n log(8n)) and Tₙ from above by μn + C√(n log(8n)) for all n ≥ 1. The [independent statement check](checks/StatementDistance.lean) expands the graph, measure, two observations and threshold functions and applies the theorem at that exact type.

The convergent thresholds use the finite rational rectangle recursion in [RectExact.lean](sources/RectExact.lean). This gives an existence and computability statement. Evaluating the recursion for a large n may be impractical. For small numerical costs, [all_distances](sources/DistanceLimit.lean) also supplies a simultaneous band from any fixed certified positive bracket. The normalized endpoints then tend to the two supplied rates.

## How the bounds are formed

With d = min(δ,1), put y = log(2n(n+1)/d), x = y + log(8n). If m ≤ μ ≤ u with m > 0, write M = (√(un)+√log(8n))² + (n mod 2). The thresholds for a single distance are

    A = mn exp(−√(2x/(mn)) − x/(mn))
    B = M + √(2My) + y.

The two failure budgets add to d/n − d/(n+1). Summation over n telescopes on the original probability space, without independence between distances. To obtain the displayed version with convergent endpoints, set m = max(log(2)/20, Rₙ − √(2 log(8n)/n)) and u = min(1,Rₙ), where Rₙ is the rational rectangle price. [DistanceExact.lean](sources/DistanceExact.lean) justifies these two choices for every positive n.

## Check the record or rebuild

Extract the folder outside other Lean projects. Work from this folder with Python 3.12 and a POSIX system. No installation or network request is performed.

~~~sh
set -eu
python3.12 -IB -S verify.py
~~~

This checks the distribution manifest, sources, recorded imports, module logs, axiom reports and the stored fresh-replay receipt. The recorded run started with zero project objects. All 103 modules were built. The 119 object-file hashes include the extra parts emitted for four modules. The unmodified Lean 4.33.1 checker replayed the graph from an empty environment. The replay consumed 541.588 CPU seconds. Its wall time includes a user-requested pause and should not be used as a continuous benchmark. The only reported axioms of the root are propext, Classical.choice and Quot.sound.

For a new independent build provide a Lean **4.33.1** binary directory (commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6) and a built Lake project with the nine revisions pinned in [lake-manifest.json](lake-manifest.json). Use a new directory outside this folder. The optional portable mode is for binaries compiled on another machine with the same source revisions.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-project
OUT=/absolute/path/to/new-distance-sources
WORK=/absolute/path/to/new-distance-build
python3.12 -IB -S verify.py prepare "$OUT"
python3.12 -IB -S "$OUT/check.py" "$WORK" --portable
~~~

For a byte-identical local runtime omit the portable flag. As an alternative to EDEN_PROJECT, EDEN_PREBUILT may name the original pinned prebuilt library directory with subdirectories for each package. That option requires byte-identical binaries. The build writes a fresh replay record to WORK/replay.json only upon success. Repeating the command on the same working tree validates prior receipts and resumes missing work. Use an empty work directory to request an entirely new build.

The additional statement file can be run with the newly built objects first on LEAN_PATH, followed by the same pinned dependency search paths. See [source acknowledgments](rebuild/ATTRIBUTION.md). No verification in this packet is presented as external peer review.
