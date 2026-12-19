# Eden FPP · Lean proof for version 6

Anton Standrik · exponential first-passage percolation on the square lattice

The observable is the minimum time from the origin to **the axial point** $(n,0)$, with independent rate-one exponential weights on undirected edges. A traversal in either direction pays the same edge weight. This archive accompanies [version 6 of the preprint](https://www.alphaxiv.org/abs/2612.eden-fpp-leanv6). The [GitHub release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v6) includes the paper, the proof and the separate numerical checks.

| Result | Assertion | Entry point |
| --- | --- | --- |
| Theorem 1 | $401430268786/10^{12} \le \mu(e_1) \le 10^{17}/244506386786418781$ | `EdenSix.axial` |
| Theorem 2 | At $n=10^6$, the point mean belongs to $[401430.268786,413032.55)$. The line and point lie together in $[397200,416200]$ with failure at most $10^{-5}$ and in $[391000,423400]$ with failure at most $10^{-55}$. | `EdenSix.million` |
| Theorem 3 | For $L\ge16(r+1)4^r$ the rational rectangle price has error at most $2^{-r}$ from above. | `EdenSix.effective`, `EdenSix.converges` |

[ArticleV6.lean](src/ArticleV6.lean) states all the results. `EdenSix.common` gives one unique deterministic time constant, almost sure and mean absolute convergence under the product measure, the effective rational procedure and both joint probabilities. `EdenSix.axial` also bounds the reciprocal. The [independent definitions](src/AxisIndependent.lean) use Mathlib only.

Use the [proof guide](Proof.md), the [interactive English and Russian map](eden-fpp-v6-map.html), the [verification record](reference/README.md) and the [source credits](SOURCES.md). The upper number is due to **s-d-h** in [Left to Solve #1184](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1184). The formal proof uses a modified numerical witness for that same number. The original upper witness has a separate integer check.

## Inspect the package

Work from the extracted `proof` directory, using a POSIX shell, Python 3.12 and the standard library. Extract with an archive tool that preserves file contents without adding files in the checked directory. Keep all intermediate results outside it. In particular, avoid adding a Finder index or Python caches to it.

~~~sh
set -eu
python3.12 -IB -S verify.py check
python3.12 -IB -S record.py
python3.12 -IB -S controls/scalars.py
python3.12 -IB -S controls/bands.py
python3.12 -IB -S controls/cuts.py src
python3.12 -IB -S controls/lazycheck.py src
~~~

The first command verifies every package file against [SHA256SUMS](SHA256SUMS) and checks the build plan. The second command reads all reference receipts and recomputes the report from the logs and trace. The remaining commands are optional independent arithmetic and small examples. They neither run Lean nor prove the two general comparison lemmas. For a larger independent check see the [control instructions](controls/README.md).

## Inputs for a clean build

* Obtain the original [axial-fpp-proof.zip](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip) by s-d-h separately. Its SHA-256 is `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. The [recipe and notices](rebuild/ATTRIBUTION.md) explain the 148 reconstructed files, 3427 distributed Lean inputs and the four additional source notices.
* Provide the Lean 4.33.1 toolchain at revision `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, including the stock `leanchecker`.
* Supply a built Lake workspace with the nine package revisions from [lake-manifest.json](lake-manifest.json). The reference workspace was [Left to Solve at a84d25c5621c](https://github.com/lefttosolve-bio/left-to-solve-biology/tree/a84d25c5621c4f1c416613194da4408ccc15bc2b). Both its manifest and its toolchain file matched byte for byte. The reader checks Git revisions, tracked changes, the toolchain and 90 direct external module files. The pinned compiler and library build remain dependencies.
* The verification commands use an existing environment. They do not install packages, download code or change the workspace's configuration. The reference timings and peak memory are in the verification record. Use a local disk with room for the sources, compiled artifacts and logs. A full run can take many hours.

Use absolute paths without symlinks for the supplied archive and output directory. The output directory must be new or empty on the first run.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-workspace
export AXIAL_ZIP=/absolute/path/to/axial-fpp-proof.zip
export WORK=/absolute/path/to/new-eden-work
python3.12 -IB -S verify.py prepare --axial "$AXIAL_ZIP" --work "$WORK"
python3.12 -IB -S controls/front.py "$WORK/src"
~~~

The preparation step assembles and checks all 3575 source files. It does not execute any script from the supplied archive. The optional last line checks examples on the upper witness after reconstruction.

## Verify the proof

For the reference Apple silicon binaries, use these commands in order.

~~~sh
python3.12 -IB -S verify.py build --work "$WORK"
python3.12 -IB -S verify.py audit --work "$WORK"
python3.12 -IB -S verify.py replay --work "$WORK"
python3.12 -IB -S verify.py readback --work "$WORK"
~~~

Alternatively, starting from a new output directory, use a single full invocation followed by readback. For a different build of the same pinned source revisions, add `--portable` to every command that uses the toolchain. This mode records the local binary hashes and checks all local source hashes, types, axioms, dependencies and the full replay. It does not require cross-machine object files to be bit-identical.

~~~sh
python3.12 -IB -S verify.py full --work "$WORK" --axial "$AXIAL_ZIP" --portable
python3.12 -IB -S verify.py readback --work "$WORK" --portable
~~~

For a small trial, `verify.py build --work "$WORK" --until V6Controls` after preparation runs only that module's prerequisites and the module. The unqualified build can resume afterwards. For a lower-only build use `--until V6Lower`. The corresponding isolated statement on the undirected graph is [CheckLow.lean](checks/CheckLow.lean), which the full audit elaborates separately.

The ordinary build accepts a file named `PAUSE` in the working directory to stop at a module boundary. Move the marker aside to resume using the same command. Reuse requires matching inputs, import receipts, outputs, and diagnostic logs. If a write was interrupted, retain the failed tree for diagnosis and use a new work directory. The audit and stock replay run to completion and have no mid-run checkpoint. A fresh replay starts from already compiled files, using `leanchecker -v --fresh ArticleV6` in the private object directory with just the local build and library search paths. The checker must exit successfully and the inputs must match again afterwards.

The reader verifies its own run. The supplied reference files record the author's run and cannot replace the mathematical tests. For any later external review, preserve both the exact source version and the new local receipts.
