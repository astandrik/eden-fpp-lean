# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

**Anton Standrik · Version 6 · December 2026**

[Preprint](https://www.alphaxiv.org/abs/2612.eden-fpp-lean) · [Article DOI](https://doi.org/10.83249/7p4k-9p26) · [Release files](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v6) · [Joint theorem](proof/src/ArticleV6.lean) · [Verification record](proof/reference/README.md) · [Credits](proof/SOURCES.md)

Give each undirected nearest-neighbor edge of the square lattice an independent rate-one exponential weight. Let $T_n$ be the passage time from the origin to $(n,0)$, and let $L_n$ be the time to the line $x=n$. The [joint proof](proof/src/ArticleV6.lean) identifies a unique deterministic limit of $T_n/n$ almost surely and in $L^1$, with

$$
\frac{401430268786}{10^{12}} \le \mu(e_1)
\le \frac{10^{17}}{244506386786418781} < 0.408987271516.
$$

The interval is 21.95% narrower than in [version 5](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v5). The new lower calculation retains two possible gaps behind a row leader. A four-mark recurrence controls the local costs. A comparison with a lazy random walk bounds the initial cost.

The upper endpoint and eleven-mask witness are due to [s-d-h, PR 1184](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1184). The formal proof sets three oriented-bond corrections to zero, retains both extra currents and proves the required signs for this choice. The [separate integer check](independent-check/README.md) covers both upper witnesses. The lower calculation in PR 1184 is independent of our proof.

## One million steps

At $n=10^6$, the point mean satisfies $401430.268786 \le \mathbb E T_n < 413032.55$. Each row gives a joint probability on the same field of edge weights.

| Event | Probability at least |
|---|---:|
| $397200 \le L_n \le T_n \le 416200$ | $1-10^{-5}$ |
| $391000 \le L_n \le T_n \le 423400$ | $1-10^{-55}$ |

The third theorem retains the rational rectangle procedure with an explicit stopping rule. It makes no convergence claim for the optimized row witnesses.

## How to verify the results

1. Read the [physical model](proof/src/AxisIndependent.lean), [proof guide](proof/Proof.md), [printed statements and axioms](proof/reference/audit/AssertV6.log), and [finite checks](proof/controls/README.md). See [CheckSites](proof/checks/CheckSites.lean) for the separately checked infimum formula and growth interpretation.
2. Download the [proof ZIP](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v6/eden-fpp-v6-lean.zip) and follow the [verification instructions](proof/README.md). Rebuilding requires the [original s-d-h proof archive](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip) separately, Lean 4.33.1 and the pinned dependencies. The [reconstruction notes](proof/rebuild/ATTRIBUTION.md) describe the 148 reconstructed and 3427 included inputs.
3. Open the [interactive proof map](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v6/eden-fpp-v6-map.html) locally. The map is bilingual and works offline. It distinguishes references in types from references in proofs and definitions.
4. Rebuild the [paper](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v6/eden-fpp-v6.pdf) from the original [embedded supplement](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v6/eden-fpp-v6-supplement.zip) using the [instructions](paper/README.md). The TeX file in the release is identical to [the source here](paper/eden-fpp-v6.tex).

Run `shasum -a 256 -c SHA256SUMS` from this directory to check the source tree. [RELEASE.sha256](RELEASE.sha256) lists the six release payloads. For citations use [CITATION.cff](CITATION.cff) or [papers.bib](papers.bib). The Zenodo archive linked in the citation file covers version 3 only.

This is an AI Track preprint. Anton Standrik selected the problem and directed the investigation. OpenAI Codex developed the formal proofs, programs, figures and manuscript. OpenResearch assisted with mathematical analysis, counterexamples and independent internal checks. The verification record documents internal work. The paper has not undergone external peer review.
