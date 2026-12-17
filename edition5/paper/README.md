# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

**Anton Standrik · Version 5 · December 2026**

This is the source attachment embedded in the manuscript. The attachment contains the TeX source, the PDF registration script, a small exact calculation and instructions to find the full Lean proofs. It carries no precompiled proof objects.

## What to inspect

* [Manuscript source](eden-fpp-v5.tex). Figures, tables and references are inline.
* [Exact arithmetic](arithmetic/SCALARS.md). Python 3.12 and the standard library suffice. The scalar calculation assumes the comparison inequalities established in Lean.
* [Root declarations](ArticleV5.lean) and [independent statement](V5Statement.lean). These are excerpts for reading. Compilation requires the complete proof kit.
* [Credits and computational records](SOURCES.md). The two companion archives listed below are separate from this attachment.

## Companion archives

Go to [GitHub releases](https://github.com/astandrik/eden-fpp-lean/releases) and select `eden-kernel-v5`. The companion files have these SHA-256 digests.

* `eden-fpp-v5-lean.zip` — `d2677b4a5f1745304bb2165651d0afd894d10e7d88e310adedbd69df1af1795a`
* `eden-12926-checks.zip` — `f51035758657eaea7f20022b8041795601099c37cc11e7b3343ba4f9bf426923`

The [recorded theorem signatures and axioms](ArticleV5.log) are copied from the fresh source build. The record of the complete replay and the intermediate verification data are in the Lean kit.

## Verify the attachment and arithmetic

Extract the original ZIP and change to its `manuscript` directory.

~~~sh
set -eu
shasum -a 256 -c SHA256SUMS
python3.12 -IB arithmetic/scalars.py | cmp - arithmetic/scalar-results.tsv
~~~

## Rebuild the PDF

Pass the path of the original, unmodified ZIP to the following commands. The compilation uses Tectonic 0.17.0 with cached packages, fonts and support files. The registration script uses Python 3.12 and pypdf 6.21.4. The attached ZIP must have the original filename beside the TeX source at typesetting time. A new directory keeps the delivered PDF intact.

~~~sh
(
  set -eu
  export BUNDLE=/absolute/path/to/eden-fpp-v5-supplement.zip
  dir="$(mktemp -d ./paper-rebuild.XXXXXXXX)"
  cp eden-fpp-v5.tex finish-pdf.py "$BUNDLE" "$dir/"
  cd "$dir"
  export TZ=UTC SOURCE_DATE_EPOCH=1797465600
  tectonic -C --keep-logs eden-fpp-v5.tex
  python3.12 -IB finish-pdf.py eden-fpp-v5.pdf rebuilt.pdf
  shasum -a 256 rebuilt.pdf
)
~~~

The final script registers the same byte string in the attachment panel and on page 1. The source attachment deliberately omits the PDF to avoid a circular dependency. Typographical and byte identity across other versions of TeX, fonts or PDF tools is untested.

## Full verification

Extract `eden-fpp-v5-lean.zip` into its own directory. The proof kit's README gives the third-party source requirement, fixed dependency revisions, build procedure, explicit audit of the statements and the complete `leanchecker -v --fresh ArticleV5` command. The independent computation of both decimal bounds from candidate 12926 uses `eden-12926-checks.zip` and three external files at a pinned revision. It runs without Lean. No script here needs to publish or communicate with a service.
