# The two-fifths bound for the axial time constant

Version 4 of [Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation](https://www.alphaxiv.org/abs/2612.eden-fpp-lean) by Anton Standrik. [Preprint DOI](https://doi.org/10.83249/7p4k-9p26) · [Release downloads](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v4) · [Sources and attribution](SOURCES.md)

## Results

On a single product field of independent rate-one exponential weights on the undirected edges of the square lattice, the normalized passage time to $(n,0)$ converges almost surely and in $L^1$ to a unique deterministic constant. The [Lean theorems](proof/src/Article40.lean) give

$$
\frac25<\frac{400150651079}{10^{12}}<\mu
\le\frac{10^{27}}{2439267478112032667356825409}<\frac{41}{100}.
$$

A separate [exact integer computation](proof/external/README.md) in Section 8.2 improves the lower endpoint to $0.400234239066$. This refinement is outside the Lean statement.

At $n=10^6$, write $L$ for the time to the line and $T$ for the time to the point. Lean proves $400150.651079<\mathbb E T<414962.108$ and both of the following joint bounds on that same field.

| Event | Probability at least |
|---|---:|
| $395000\le L\le T\le418000$ | $0.99998433$ |
| $389600\le L\le T\le425250$ | $1-10^{-54}$ |

## Verification

- [Statement file](proof/src/FortyTargets.lean) · [Actual type and axiom reports](proof/reference/logs/Article40.log) · [Recorded audit](proof/Verification.md)
- [Rebuild guide](proof/README.md) · [Пояснения по-русски](proof/Proof.md) · [Article sources and cross-checks](paper/README.md)
- [Release hashes](RELEASE.sha256) · [File hashes within this tag](SHA256SUMS)

For a quick check from this directory use a Python 3.12 interpreter with the standard library.

~~~sh
shasum -a 256 -c SHA256SUMS
python3.12 -IB proof/inspect_record.py
python3.12 -IB paper/check_article.py
python3.12 -IB proof/binding.py
python3.12 -IB proof/coverage40.py
python3.12 -IB proof/envelopes40.py
python3.12 -IB proof/external/run.py
~~~

The proof archive and this tagged tree contain the same extension sources and verification records. For the offline proof map, open the file eden-lean-map.html from the extracted proof archive. A new Lean build requires the additional upstream archive of s-d-h and the toolchain specified in the rebuild guide.

The checks are internal. They do not substitute for external scientific review. The first three release tags remain available.
