# Eden FPP, version 3

Anton Standrik, December 2026. Supporting material for *Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation*.

- `eden-fpp-v3.tex` is the manuscript. To rebuild the paper, place this archive (`eden-fpp-v3-supplement.zip`) in the same directory as the TeX source and run XeLaTeX or Tectonic. The paper also typesets without the attachment. The distributed version uses Tectonic 0.17.0 with the original ZIP in place. Run `SOURCE_DATE_EPOCH=1797292800 tectonic eden-fpp-v3.tex` followed by `python3 -IB finish-pdf.py eden-fpp-v3.pdf final.pdf` to register the same ZIP in the PDF attachment panel. Only the latter step needs pypdf (tested with 6.21.4). PDF bytes can vary with the TeX distribution, fonts and platform.
- `check-rounding.py` checks the arithmetic of the stated bounds using exact fractions. Run `python3.12 -IB check-rounding.py` and compare its output to `rounding.json`. This check assumes the analytic inequalities and the row certificates.
- `eden-theorem2-kernel.zip` provides the finite-distance Lean sources, the price generator, the pinned plan, target declarations and results. It uses the verified inputs in the [base release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v1).
- `eden-three-audit.zip` contains the common statements and their verification in the two proof environments. It also uses the [second release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v2). The distinction between the original and strengthened statements is explained in its README.
- The two files in lean/ named EditionThree.lean and Independent.lean give the main statement on the undirected graph and a direct transcription with the measure and paths written out. The three new conclusions are the eight tail estimates, both joint bounds with 24 decimal places and the single theorem collecting the results of version 3. The optional reader displays the dependency graph of that theorem.
- Check `SHA256SUMS` before unpacking the two included proof archives. Follow the guides in the order of Section 14. The large base and refinement inputs are distributed through the two earlier releases. Keep the compiled directories separate. The checks use Lean 4.33.1 and the pinned dependencies. Binary equality was tested on arm64 macOS.

## Last step after the common audit

Use a fresh copy of the lean/ directory in this supplement. Keep the inputs and their work directories as produced by the full verification. Use the physical absolute paths of all six directories. The following commands assume that the five input variables have already been set as in the common kit.

~~~sh
export EDEN_AUDIT=/absolute/path/to/eden-three-audit
unset LEAN_PATH
cd eden-fpp-v3/lean
python3.12 -IB verify.py
~~~

The common audit may finish from a fresh build or a full resumption. The new step checks 4,848 local object hashes in their search order and 16 auxiliary files. It recompiles WalkHarris in the six-window environment, then compiles and replays both final modules. A separate negative test expects 21 specific type mismatches and rejects nine damaged forms of the diagnostics. The command also exports the graph and checks its canonical digest. Success requires exit status zero and the last line below.

~~~text
PASS version 3 on one field of unordered lattice edges.
~~~

A direct application of the main proof verifies the independent transcription. This is a check of the statement. The two complete runs of the integer table certify the same finite witness. These checks were internal. To inspect the sources, start with the declaration EdenWalk.version_three in lean/EditionThree.lean.

The [third release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v3) also links the offline proof graph for all three theorems. Section 14 and the references describe upstream sources, contributions and AI assistance.
