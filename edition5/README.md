# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

**Version 5 · Anton Standrik · December 2026**

[Preprint on alphaXiv](https://www.alphaxiv.org/abs/2612.eden-fpp-lean) · [Article DOI](https://doi.org/10.83249/7p4k-9p26) · [Release files](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v5) · [Proof guide](proof/Proof.md) · [Credits](SOURCES.md)

For independent rate-one exponential weights on the unordered nearest-neighbor edges of the square lattice, let $T_n$ be the time from the origin to $(n,0)$ and $L_n$ the time to column $n$. The normalized time $T_n/n$ converges almost surely and in $L^1$ to one deterministic constant. The joint Lean theorem gives

$$
0.400234241705<\mu(e_1)\le\frac{10^{28}}{24395186016480318590202839368}<0.409916939894.
$$

### What changed since version 4

The G01 lower bound of $0.400234239066$ was formerly an external integer calculation. The formal proof now includes that bound and improves it by correcting the initial second moment. The upper bound uses the shifts and transfers of [lettuceclashroyale-dev, candidate 12926](https://github.com/lettuceclashroyale-dev/left-to-solve-biology/tree/080b1a4ed69f8b1188de5890f33208090f38f597/evidence/eden-fpp-time-constant-z2/lettuceclashroyale-dev-3), building on s-d-h and mrcoven94. [Yiran Cao's preprint](https://www.preprints.org/manuscript/202612.1707) provides a related comparison for the same model.

At $n=10^6$, the point mean satisfies $400234.241705<\mathbb E T_n<414919.650$. Both events below use the original field of edge weights.

| Event | Probability at least |
|---|---:|
| $395000\le L_n\le T_n\le418000$ | $0.99998854$ |
| $389600\le L_n\le T_n\le425250$ | $1-1.45\cdot10^{-55}$ |

A separate rational rectangle computation converges to the same constant and provides a stopping rule for any prescribed absolute error.

### How to verify

1. **Read the claims.** [Independent definition](proof/src/AxisIndependent.lean) · [Precise statements](proof/src/V5Statement.lean) · [ArticleV5](proof/src/ArticleV5.lean) · [Types and axiom reports](proof/reference/logs/ArticleV5.log).
2. **Check the proof.** Follow [proof/README.md](proof/README.md) using Lean 4.33.1 and the separately obtained [s-d-h proof archive](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip). The kit carries 485 source files and reconstructs the other 100. The [recorded clean build and kernel replay](proof/Verification.md) cover all 585 modules. The [offline proof map](proof/eden-v5-map.html) is available in English and Russian.
3. **Repeat the independent numerical checks.** [Instructions](independent-check/README.md) explain how to read the three original files of candidate 12926 as data and recompute both endpoints. The Lean lower result uses the stronger G01 argument.
4. **Rebuild the article.** The [source supplement](paper/README.md) includes the TeX file and a standalone rational check. The PDF embeds exactly the released supplement. Keep its ZIP beside the TeX file during compilation.

Run `shasum -a 256 -c SHA256SUMS` in this directory before starting the build. [RELEASE.sha256](RELEASE.sha256) lists the five release payloads and matches the checksum file in GitHub Releases. Each archive also includes its own manifest.

This is an AI Track preprint. Anton Standrik directed the investigation. Codex developed the proofs, programs and manuscript. OpenResearch assisted with analysis and independent checks. The verification is internal. The paper has not been externally peer-reviewed.
