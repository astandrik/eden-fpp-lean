# Provenance and evidence map

## Relation to the public programs

The [lower program](evidence/eden-fpp-time-constant-z2/astandrik-8/README.md)
matches [PR 451](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/451)
at [85cd2e1f](https://github.com/astandrik/left-to-solve-biology/tree/85cd2e1fdcd139f0143ebdbb798f2be20d2d63f8/evidence/eden-fpp-time-constant-z2/astandrik-8).
Its reported lower endpoint is 0.3843338617. Candidate generation uses a
schedule of rates. At 1.37285 the program refines the last pair of tables
and completes the original integer check. The ten final arrays are reused
unchanged for the additional scan at 1.3728496 in `extensions/rational`,
which gives 0.3843339737. See [the rate schedule](axial-proof.md).
The original claim.json still reports the earlier claim.

The [13-row program](evidence/eden-fpp-time-constant-z2/astandrik-9/README.md)
is supplied in full here. Its run.py has SHA-256
`72c3e2e5ccb5eebd857c408bc4c994dbed306b047447659ca45ae2775a6bd088`.
The copy in `extensions/wide` is byte-identical.
[PR 450](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/450)
at [9484667f](https://github.com/astandrik/left-to-solve-biology/tree/9484667fd46700faa71784b8dc4733cf29df824b/evidence/eden-fpp-time-constant-z2/astandrik-7)
was the 12-row predecessor. It gave 0.435934447.
Public reviews by jswiergo [5646](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=5645)
and [5660](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=5659)
concern the two previous PRs. Neither review is evidence of external
verification of the new endpoints or the finite-distance theorem.

## Dependencies and credit

- The six-row construction builds on [PR 366](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/366) and earlier work. TheBeems developed a finite line estimate with a two-block comparison in [PR 382](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/382). See also [PR 383](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/383).
- The upper representation builds on [PR 375](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/375), the conditional-site work of aaroncaoyiran258 and [PR 398](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/398), and [PR 409](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/409).
- The previous signed-window work includes [PR 417](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/417), [PR 411](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/411) and [PR 427](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/427). The source of [PR 419](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/419) by mrcoven94 uses three window lengths, two optional sites, deeper sites and a fragmentation bound. The present comparison extends that work. See the references in the manuscript for the published literature.
- The archived upper and lower programs and the auxiliary upper program in `extensions/wide` contain their source notices. `LICENSE-programs.txt` reproduces the Apache 2.0 text from the original evidence. The open-source notices apply to those adapted programs. No blanket license is asserted for third-party materials.

## Numerical witnesses

- `runs/lower-main.log` and `runs/lower-scalar.log` record the original
  program output and the separate five-window scan. The successful block
  for the final paper starts with `rate 13728496/10000000`.
- `runs/new-main.log` and `runs/new-scalar.log` are OpenResearch runs
  04cc90cc and b632c7dd. The second uses a separately implemented C++ checker.
  All nine price maxima agree. The two implementations share the Python
  export. The checker validates its structure and physical support.
- `runs/policy-full.log` (811791f8) supplies a second export and a check of
  the nine price maxima. Its additional lower endpoint 0.434953229 concerns
  one restricted policy only. It is not a lower bound for the lattice.
- `runs/v5.log` is the output of the current arithmetic reduction.
  `link.py` reproduces it from fresh lower and upper scalar logs. Archive
  contents suffice without an OpenResearch account or an external data file.

- `runs/burnside.log` records fixed-word and orbit counts. The
  [counting program](burnside.py) was written separately from the graph
  generator. The [geometry lemma](lean/Plane.lean) isolates what needs to
  be proved about the physical support of each certified transition.

## Finite graphs and the strip

[Häggström and Pemantle, pp. 683–684](https://sites.math.duke.edu/~rtd/FPP/Pemantle-Haggstrom.pdf#page=3)
describe the Richardson growth rates. Section 8 proves equality of the
joint arrival laws on the finite subgraphs used here. The coupling argument
in this draft is mathematical.

The contents of `strip-potential.txt` are the normalized prices after 23
sweeps of the strip recurrence, keyed by the two five-bit masks.
The local proof in [STRIP.md](STRIP.md) needs only these integers.
`check_strip.py` enumerates physical directed bonds and verifies each
inequality independently of the routines that found the table. It also
regenerates all prices and compares them with the stored witness.
The checker and the witness are retained from draft 3.

## Association and entropy

The Harris step is an application of the classical product inequality.
See [Y. Zhao, MIT 18.226, Theorem 7.1.5](https://ocw.mit.edu/courses/18-226-probabilistic-methods-in-combinatorics-fall-2022/mit18_226_f22_lec_full.pdf#page=114).
The supplied Lean proof derives the finite product inequality and its application
to countably many edges. The general Harris theorem is not a novelty claim.
For entropy tensorization see [Damron, Hanson and Sosoe, Proposition 2.7](https://arxiv.org/pdf/1401.0917#page=10).
The proof in the paper truncates the path cost before invoking their
square-integrable formulation. [HARRIS.md](HARRIS.md) specifies the verification boundary.

The original question and the program runner are documented in the public [Left to Solve repository](https://github.com/lefttosolve-bio/left-to-solve-biology/tree/a84d25c5621c4f1c416613194da4408ccc15bc2b). Codex assisted with the computations and manuscript. OpenResearch provided the experiment environment and literature retrieval.
