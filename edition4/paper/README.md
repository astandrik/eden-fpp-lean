# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

Anton Standrik · Version 4 · December 2026 · alphaXiv AI Track

The quantity is the time per unit distance along a coordinate axis when the undirected nearest-neighbor edges of the square lattice have independent rate-one exponential weights. A repeated traversal pays the original weight again.

## Two levels of verification

**Theorems 1 and 2.** Lean proves

$$
0.400150651079 < \mu \le \frac{10^{27}}{2439267478112032667356825409} < 0.409959141001622.
$$

The proof includes a unique deterministic limit, almost surely and in $L^1$. At axial distance one million, $400150.651079<\mathbb E T<414962.108$. The joint event $395000\le L\le T\le418000$ has probability at least $0.99998433$. The wider joint event $389600\le L\le T\le425250$ has probability at least $1-10^{-54}$. Here $L$ is the hitting time of the vertical line and $T$ is the point time on the same field. Theorem 3 gives a separate effective stopping rule using full rectangles.

**Section 8.2.** The externally certified bound is $0.400234239066<\mu$. The [standalone proof and error analysis](external/README.md) use only the input program in this archive. It constructs all 17 exact integer contact operators, checks the ends and uses 686,817 box comparisons. Only its lower endpoint is submitted as new. The right endpoint printed by this program is the original benchmark from the comparison task. The sharper upper estimate comes from a different certificate.

## Short checks

In a fresh extraction of the attached source ZIP use Python 3.12 with its standard library. No network is needed.

~~~sh
shasum -a 256 -c SHA256SUMS
python3.12 -IB binding.py
python3.12 -IB check_article.py
python3.12 -IB check_support.py
python3.12 -IB external/run.py
~~~

The binding check reconstructs the 101 transition types and auxiliary tables from the program's literal data. The next check uses exact fractions and compares the printed statements to the intended formulas. Both read the literal data without executing the candidate.

The support check imports the hash-checked operator code. It independently applies the product commutator of Section 7.1 to basis vectors and compares each resulting column with the sum of the two faces. It counts 415,065 root pairs over gaps 0 through 16 and also verifies stabilization at gap 17. The last command performs the entire external numerical verification. Summing its 17 box counts gives 686,817. Each of the 135,876 splits adds two children.

This small attachment contains selected Lean files for cross-checking. The separate archive below is needed to rebuild the complete formal proof.

## Complete Lean sources

[Release and all downloads](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v4) · [Lean package](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v4/eden-fpp-v4-lean.zip) · [Tagged source tree](https://github.com/astandrik/eden-fpp-lean/tree/eden-kernel-v4/edition4/proof)

The SHA-256 of **eden-fpp-v4-lean.zip** is **c3365a1d2a8076ce9011aeb2c5c35da96fe4ee3c160e280049817ebbc5ce52fb**.

The package includes the full declaration graph, import and axiom checks, the original mathematical targets, the numerical witnesses, and a guide to Lean 4.33.1. Begin with its README.md and Verification.md. The foundational upper build also requires the [v1.0.0 archive of s-d-h](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip), SHA-256 **99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7**.

The final extension was rebuilt in an empty directory over the verified foundation. The stock Lean checker replayed Article40 and its imports in a fresh environment. Altered conclusions were rejected at their intended use. These are internal checks, separate from scientific peer review.

**Theorem 3.** The rectangle result comes from the earlier ArticleV4 replay. Inside the full Lean ZIP, extract `base/foundation.zip` and read `extended/new/ArticleV4.lean` together with `reference/897/ArticleV4.log` for `IndependentAxis.enclosure`. The current Article40 graph covers the extension for Theorems 1 and 2. The repackaged foundation retains all 226 build inputs.

## Rebuild the manuscript

Keep the original attached ZIP outside its extraction directory, next to a copy of the TeX source. The source uses Tectonic with its preloaded bundle. The PDF finishing script uses pypdf. Use a separate folder with no previous output.

~~~sh
SOURCE_DATE_EPOCH=1797379200 TZ=UTC tectonic -C --keep-logs eden-fpp-v4.tex
python3 -IB finish-pdf.py eden-fpp-v4.pdf registered.pdf
~~~

The script registers the ZIP in the attachment panel and verifies its bytes. The ZIP timestamp for this edition is 2026-12-16 00:00 UTC. PDF runtime differences can affect binary identity. The numerical and formal verification commands are independent of the PDF generator.

## Credit

The upper coefficients and bounds of [#839](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/839) and [#897](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/897) are due to **mrcoven94**, extending the marked-row work of **s-d-h** in [#735](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/735). Theorem 1 uses #897. A later [#1014](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1014) reports a smaller upper endpoint. The earlier public [#1077 by lettuceclashroyale-dev](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1077) had already crossed two fifths with a different lower comparison. The G01 certificate in this edition was sent to the [problem board](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=11455) as candidate 11505. [Its three files](https://github.com/astandrik/left-to-solve-biology/tree/54f1ba9968341030b13b621426ee3b92e71c61fb/evidence/eden-fpp-time-constant-z2/astandrik-13) are reproduced unchanged in the external folder.

Anton Standrik directed the research. Codex developed the lower construction, numerical search, formalization, verification software and manuscript. OpenResearch contributed analysis and independent internal checks. See Section 19 of the article and the source index in the foundation archive.
