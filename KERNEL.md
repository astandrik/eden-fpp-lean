# Eden FPP · kernel proof of both paper bounds

For independent Exp(1) weights on the undirected nearest-neighbour edges of the square lattice, Lean 4.33.1 proves

$$
0.3843339737 \leq \mu(e_1) \leq 0.434953314.
$$

One deterministic constant works almost surely for the limit of $T(0,(n,0))/n$. The conclusion quantifies over the original product law and all finite walks. The lower proof also gives $0.384333973715964 < \mu(e_1)$. These statements concern the axial time constant in [Theorem 1](https://www.alphaxiv.org/abs/2612.eden-fpp-lean). This release makes no claim to determine its exact value or to certify every statement in the paper.

## Review

- [Joint theorem](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/source/PaperBounds.lean) and [literal type checks](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/source/PaperAudit.lean)
- [Lower bound](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/eden-lower-kernel/source/PaperLower.lean) and [upper comparison](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/source/math/BatchProof.lean)
- [Printed types and axioms](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/results/traces/PaperAudit.log) and [second derivation](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/independent/Independent.lean)
- [Edge indexing and passage time](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/validation/ReviewCore.lean) and [separate check of the conclusions](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v1/kernel/validation/ReviewAudit.lean)

The proof of `EdenPaper.eden_fpp_time_constant_z2` has no hypotheses about the tables, graph or convergence. The reported axioms are `propext`, `Classical.choice` and `Quot.sound`. The table generators supply data. No return value of an external program is taken as proof. The checker verifies membership in the global table, the geometry of the selected moves and the price inequalities. The 6,567 blocks cover all 13,448,351 words and their eight masks.

## Reproduce

Use the attached [eden-paper-kernel.zip](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v1/eden-paper-kernel.zip). GitHub's automatic source archives omit the large inputs. The tagged source tree contains a reading copy of the proof and selected receipts. The release asset is the buildable distribution.

Extract it and enter `eden-paper-kernel`. The checks below use Python 3.12. The first checks stored evidence and does not compile Lean.

```sh
python3.12 -I -B verify.py audit
```

For a full replay use Lean and leanc 4.33.1, Git, C and C++17 compilers and a 64-bit little-endian POSIX machine. Set `EDEN_LEAN_BIN` to the absolute path of the Lean bin directory and `EDEN_PROJECT` to the absolute path of a project containing the nine built packages in `eden-lower-kernel/source/lake-manifest.json`. The [reference project](https://github.com/lefttosolve-bio/left-to-solve-biology/tree/a84d25c5621c4f1c416613194da4408ccc15bc2b) supplies the dependency pins. Check out the specified revisions and build the dependencies before running the standalone check. The replay itself does not install dependencies.

```sh
python3.12 -I -B verify.py full --jobs 2 --builders 4
```

Allow several hours and about 90 GiB free disk space. For less concurrent memory use, choose one job and one builder. The sample mode `python3.12 -I -B verify.py sample` tests 23 blocks and cannot establish the interval.

A clean replay from the original distribution, starting with no local proof objects, took about 3 h 23 min on arm64 macOS. All 2,132 main object paths matched the first compilation byte for byte. The public bundle removes local experiment identifiers and includes this English guide. The proof sources, input bytes and verification code are identical to the clean replay. A separate local OpenResearch assembly imported the checked leaves, verified their hashes and derived the same conclusion without importing PaperBounds. Both checks are author-side verification. They do not imply acceptance by Left to Solve.

## Provenance

The [pinned computational supplement](https://github.com/astandrik/eden-fpp-lean/blob/fd00196a80c774dca98157cc0abf645d2a794d41/SOURCES.md) documents the two certificates. Subsequent proposals to improve the numerical endpoints are outside this release.

The probability sources include a compatibility port of [openai/math](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1) and material from [FPP-Geodesics](https://github.com/nitromannitol/FPP-Geodesics/tree/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd). Source headers and both upstream licenses are retained. The attached README files include further details in Russian. Proof development and the checks were AI-assisted using Codex and OpenResearch.
