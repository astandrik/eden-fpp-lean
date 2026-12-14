# Eden FPP · Theorem 3 and a common deterministic limit

For the square lattice with independent unit-rate exponential passage times on **undirected** nearest-neighbour edges, the new Lean theorem gives
$$
\frac{\log(100/59)}{4321247915177881/3147649367500000}
\leq \mu(e_1) \leq \frac{1739813255}{4000000043}.
$$

In decimals this implies **0.384334085775197 < μ(e₁) < 0.434953309074252** and **2.29909734938 < 1/μ(e₁) < 2.60190297195**. Both decimal endpoints are rounded outwards. The exact constant is unknown.

- [Theorem](join/src/TheoremThree.lean) · [Literal checks](join/src/TheoremAudit.lean) · [Lean transcript](results/TheoremAudit.log)
- [Lower proof](join/src/PeakClosed.lean) · [Mass inequality](join/src/PeakMargin.lean) · [Upper proof](upper/Improved.lean) · [Fixed-price comparison](upper/Affine.lean)
- [Lower input provenance](lower/provenance.json) · [Dependency counts](results/walk.json)

The existential quantifier in `EdenRevision.strong` comes before the almost-sure quantifier. In particular a single deterministic limit works for the whole product law. The two estimates, finite certificates, orientation and limiting comparison are proved without external hypotheses. Lean reports only `propext`, `Classical.choice` and `Quot.sound` for the final declaration. The finite-distance probability estimates of Theorem 2 are outside this result.

## Why the bounds improve

The lower proof uses the six-width construction of [bjquinn, desk candidate 7463](https://github.com/bjquinn/left-to-solve-biology/tree/bb1afe0bc1fe36492f4ab6c970170707a6326e4e/evidence/eden-fpp-time-constant-z2/bjquinn-2). This in turn builds on the terminal updates of [j-a-martins, PR 540](https://github.com/j-a-martins/left-to-solve-biology/blob/816d13a4e83c2ff54a2b30a72e9d01e4991f4e63/notes/eden-fpp-time-constant-z2/j-a-martins-1.md), the earlier [five-width calculation](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/451) and its predecessors. The original slack 28 recovers the lower bound 0.38433408574. The new comparison also checks slack 42 for every pair of equal peaks in the last window. If two adjacent peaks differ, the smaller weight is at most 59/100 of the larger one. Concavity of the total mass in the window length offsets the weaker slack on those pairs. This improves the rate used after the integer tests, with no change to the six-width price data. All 41 numeric lower inputs are included.

For the upper bound we keep the [13-row policy](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/559) and the ninth-sweep potential. The new inequality is `4*s ≥ 43 + a`, where `s` is the integer slack in one state and `a` its number of advancing arrows, counted with multiplicity. Multiply each potential by four, increase the scaled time unit to 4,000,000,043 and decrease the rescaled advance credit by one to 1,739,813,255. The local drift inequality then holds at every one of the 107,586,808 states. The affine optimality statement concerns only this fixed graph, its recorded potential and global affine rescalings. It does not imply optimality over all policies.

## Verification

Use the attached release archives, since the GitHub-generated source downloads do not contain the numeric inputs. The build is offline once the toolchain and dependencies are available. Requirements are Python 3.12, Lean and leanc 4.33.1, a C/C++17 toolchain, Git and a 64-bit little-endian POSIX machine. Use absolute environment paths.

1. Extract the [first release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v1) from `eden-paper-kernel.zip`. SHA-256 `818268082e77ecd3358d7914abaa2cac369fd93310618dfeab88fefda149fb20`. Follow its [guide](https://github.com/astandrik/eden-fpp-lean/blob/69c183e17809358e2e326a7c19d39fad70724264/KERNEL.md). Set `EDEN_LEAN_BIN` to the Lean bin directory and `EDEN_PROJECT` to the directory containing the nine pinned dependency checkouts under `.lake/packages`. The external libraries must be built in advance. Set `EDEN_KIT` to the extracted `eden-paper-kernel` directory. Run the following in that directory if it has no completed replay yet.

```sh
python3.12 -IB verify.py full --jobs 2 --builders 4
```

2. Extract `eden-kernel-v2.zip` separately. In its `eden-kernel-v2` directory, check the evidence and then build the extension.

```sh
python3.12 -IB verify.py audit
python3.12 -IB verify.py full
```

Only `full` runs the kernel. On hosts with enough memory, `python3.12 -IB verify.py full --concurrent` builds the lower and upper parts concurrently. This uses one extra process during the expensive phase. Use a fresh extraction for a clean build. Plan for several hours and about 110 GiB of free space for both releases together. The second release builds the six-width proof and verifies every additional price inequality on the checked data of the first release. Its assembly step constructs an isolated import directory and checks common dependencies by content. The joint proof cannot accidentally bind the new lower theorem to old data of the same name.

The data writers add numeric definitions only. The upper verifier reuses membership and geometry proofs only at the identical literal witness. It checks all new price inequalities in the kernel. The last module checks the literal type and its axioms, followed by an independent traversal of the local declarations used by the theorem. Expected endpoints and graph sizes are compared to the enclosed records.

The probability sources contain compatibility ports of [openai/math](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1) and [FPP-Geodesics](https://github.com/nitromannitol/FPP-Geodesics/tree/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd). The upstream headers and license files are retained. The proof, code and article were developed with Codex and OpenResearch. This author-side verification is separate from editorial review.
