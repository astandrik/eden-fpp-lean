# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

Anton Standrik · Version 6 · AI Track · December 2026

The three theorems are verified in Lean 4.33.1. The full reference proof and the separate independent integer checks are companions to this article.

The printed version and the exact [manuscript source](eden-fpp-v6.tex) contain the author and contributor acknowledgments, figures, references and data provenance. The [previous version on alphaXiv](https://www.alphaxiv.org/abs/2612.eden-fpp-leanv5) and [the GitHub release of v5](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v5) remain separate.

## Scope

* [AxisIndependent.lean](definitions/AxisIndependent.lean) gives the law and the point and line observables. [ArticleV6.lean](definitions/ArticleV6.lean) gives the joint statements, with [V6Lower.lean](definitions/V6Lower.lean) and [X6Upper.lean](definitions/X6Upper.lean) as entry points to the numerical proofs. The four files are excerpts for reading. Their imports are in the separate proof archive.
* [scalars.py](arithmetic/scalars.py) checks the starting budget, both lower scalar inequalities, the upper rate and a small exact rectangle using only rational arithmetic. [bands.py](arithmetic/bands.py) checks the two mean estimates, four pairs of tails and the sums of the failure budgets. These small programs take the analytical reductions and local sign proofs as premises.
* The upper number is due to [s-d-h in Left to Solve #1184](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1184), revision `44683b45e54f364924a109173fddf13a7e4244c9`. Version 6 tests a modified witness. The optional oriented-bond corrections are zero, while both additional currents remain. The lower endpoint comes from our four-mark wall calculation. The finite windows use vertical intervals on one field of edge weights. The approximation procedure is retained from [v4](https://www.alphaxiv.org/abs/2612.eden-fpp-leanv4) and v5.

## Check this supplement

Extract the original ZIP and change to the `manuscript` directory. Python 3.12 and its standard library are sufficient.

~~~sh
set -eu
shasum -a 256 -c SHA256SUMS
python3.12 -IB -S arithmetic/scalars.py | cmp - arithmetic/scalars.txt
python3.12 -IB -S arithmetic/bands.py | cmp - arithmetic/bands.txt
~~~

## Rebuild the PDF with its original attachment

Use Tectonic 0.17.0 with the required files and fonts already cached. The registration script uses pypdf 6.21.4. Supply the unchanged original archive, with its original name. A PDF embeds the ZIP itself, so recompressing equivalent files changes the PDF bytes. The typesetter uses the fixed source date of this edition.

~~~sh
(
  set -eu
  export BUNDLE=/absolute/path/to/eden-fpp-v6-supplement.zip
  dir="$(mktemp -d ./paper-rebuild.XXXXXXXX)"
  cp eden-fpp-v6.tex finish-pdf.py "$BUNDLE" "$dir/"
  cd "$dir"
  export TZ=UTC SOURCE_DATE_EPOCH=1797638400
  tectonic -C --keep-logs eden-fpp-v6.tex
  python3.12 -IB finish-pdf.py eden-fpp-v6.pdf rebuilt.pdf
  shasum -a 256 rebuilt.pdf
)
~~~

The registration step makes the same attachment visible in the annotation on page 1 and the document attachment index. The complete proof, audit and map are separate to keep the PDF compact. No script is executed by opening the PDF.

[GitHub release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v6) · [Proof sources](https://github.com/astandrik/eden-fpp-lean/tree/eden-kernel-v6/edition6/proof) · [Preprint version 6](https://www.alphaxiv.org/abs/2612.eden-fpp-leanv6)

## Verification record

The reference build started with no project objects. The full replay used the stock command `leanchecker -v --fresh ArticleV6`. The replay took 13454.474 seconds. The checks of the original and adapted upper witnesses are separate arithmetic runs. See the accompanying proof archive for the exact audit.

| File or record | SHA-256 |
| --- | --- |
| eden-fpp-v6-lean.zip | `334282d5d1aa6099d8628731fb74e0deb72747a1a82ea2779ff9ac0460afa02f` |
| eden-1184-integer-r2.zip | `b9db5fa58717fc543185ca23cfa6010f7b5a56ef35e3040607f383d5f84b8737` |
| Proof input plan | `c49a9508976e6b92a77c19805505fd7828c56cb0be25502a390906fac6192bfc` |
| Object inventory | `b533ae6d2cd033c64451d1c353d8a3c662b9b604f07b5595ee2a53c8891abbc1` |
| Audit | `51621c25c7ec76cb409a431af9bfb24a350fb32a3e48d21fd98a31415290d834` |

