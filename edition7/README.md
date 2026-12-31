# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

**Anton Standrik · Seventh edition · December 2026**

[Article PDF](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v7/eden-fpp-v7.pdf) · [Preprint series](https://www.alphaxiv.org/abs/2612.eden-fpp-lean) · [Article DOI](https://doi.org/10.83249/7p4k-9p26) · [All release files](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v7)

On the square lattice, give each undirected nearest-neighbor edge an independent exponential weight of mean one. The [joint theorem](proof/src/ArticleRim7.lean) bounds the same deterministic time constant for arrival at the vertical line $x=n$ and at the point $(n,0)$. After division by $n$, both times converge to it almost surely and in $L^1$.

$$
\boxed{\frac{40169171120966}{10^{14}} \leq \mu(e_1)
\leq \frac{10^{17}}{244709083731903178}}.
$$

The interval is 7.94% narrower than in [version 6](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v6). Most of the reduction comes from the inputs of [mocca95](https://github.com/mocca95/left-to-solve-biology/tree/4deb054ed704114944e0cb2700e8db3b7fef70f5/evidence/eden-fpp-time-constant-z2/mocca95-1) and [justinehler](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1329). This edition improves the former lower bound by 0.00000075124847 and decreases the latter upper bound by about 0.0000000891631. The [source notes](proof/SOURCES.md) credit the earlier constructions and separate the comparisons.

## What the proof covers

* **Lower bound.** The full initial wall, a directional price and separate height payments give the five-bin estimate. The [sector proof](proof/src/Q7TriAll.lean) checks 254 matrices and 257 oriented cases with the original [convolution](proof/src/Q7SChecks.lean).
* **Upper bound.** A connectivity test on four rows and changes to all twelve current coefficients yield the endpoint in §18.2. The [upper proof](proof/src/UpperRim7.lean) uses 2,486 triples, 503 shared matrices and 515 mask products. The additional restrictions in §18.3 apply within this fixed family of certificates.
* **One million steps.** Write $L_n$ and $T_n$ for the line and point times. At $n=10^6$ the mean satisfies $401691.71120966\leq\mathbb E T_n<412691.96$. The two rows below use the same field of edge weights.
* **All distances and all times.** The [integer-distance result](proof/src/DistanceTheorem.lean) and [real-time corollary](paper/time/src/RimTime7.lean) give simultaneous enclosures for both passage times and both fronts, for each fixed failure probability. A separate argument tightens selected bounds at up to 41 distances fixed in advance.
* **Approximation.** The rational stopping rule uses finite rectangles. It does not require convergence of the specific optimized numerical schemes.

| Joint event at one million steps | Probability at least |
|---|---:|
| $397430\leq L_n\leq T_n\leq415830$ | $1-10^{-5}$ |
| $391230\leq L_n\leq T_n\leq423020$ | $1-10^{-55}$ |

## Select the right witness

| Calculation | Exact endpoint | Where to look |
|---|---|---|
| Lean lower bound in both trees | 40169171120966/10¹⁴ | [LowerV7](proof/src/LowerV7.lean) |
| Separate six-bin arithmetic | 40169170901641/10¹⁴ | [Candidate 22165](companions/eden-lower-40169170901641/evidence/eden-fpp-time-constant-z2/astandrik-15/README.md) |
| First upper bound, Theorem 1 and Tables 4, 5, 7 | 10¹⁷/244709069338783178 | [First comparison](companions/eden-upper-244709069338783178-integer/README.md) |
| Revised upper bound, §18.2 and default proof | 10¹⁷/244709083731903178 | [Revised comparison](companions/eden-upper-244709083731903178-integer/README.md) and [candidate 22239](paper/upper/README.md) |

The candidate programs are separate checks. Neither program supplies an assumption to the Lean theorem. The interval calculator uses the first pair for compatibility with the printed tables.

## Verify or explore

1. Read the [exact types and axioms](proof/reference/Assert7.log), [model checks](proof/checks/Meaning.lean), [proof graph guide](proof/viewer/README.md) and [scope of the evidence](proof/reference/README.md).
2. Use [the proof kit](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v7/eden-fpp-v7-lean.zip) or enter [proof](proof/README.md). Running `python3.12 -IB -S verify.py reference` there checks the archived evidence. For a new kernel check use the [full instructions](paper/REPRODUCE.md) and the [separately supplied source](proof/rebuild/ATTRIBUTION.md).
3. Download the [bilingual offline map](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v7/eden-fpp-v7-map.html) or the [interval calculator](tools/eden-v7-intervals.html). The [supplement](paper/README.md) includes exact arithmetic checks and a [page-by-page source index](paper/lean-index.tsv).
4. To regenerate the release files from this directory, use the command below with the Python environment containing pypdf 6.21.4, Tectonic 0.17.0 and its cached packages. No network is required. Use a new physical path outside the checkout. Packaging does not run the theorem prover.

~~~sh
shasum -a 256 -c SHA256SUMS
python3.12 -IB -S rebuild.py /absolute/path/to/new-output --pdf-python /path/to/python3.12
python3.12 -IB -S rebuild.py /absolute/path/to/new-output --compare
~~~

The [source manifest](SHA256SUMS) covers this tree. The [release manifest](RELEASE.sha256) covers the downloadable assets and appears there as `SHA256SUMS`. Exact byte reproduction depends on the specified Python, ZIP compression and typesetting environment. The numerical checks for both upper archives use a C++20 compiler. See [verification results](VERIFICATION.md).

## Attribution and citation

Anton Standrik selected the problem and directed the investigation. OpenAI Codex assisted with derivations, witness search, formalization, verification and writing. OpenResearch supplied internal reviews and counterexamples. This is an AI Track preprint. Internal reproducibility checks do not constitute external peer review. Sources and notices for the original and adapted files accompany the [proof](proof/SOURCES.md). Use [CITATION.cff](CITATION.cff) or [papers.bib](papers.bib). The article DOI and the version-specific software records identify different works.
