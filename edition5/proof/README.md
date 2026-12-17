# Exponential first-passage percolation on the square lattice

**Companion to version 5 of the preprint by Anton Standrik.** The root of the Lean 4.33.1 proof is [ArticleV5.lean](src/ArticleV5.lean). The [proof guide](Proof.md) describes how the local estimates reach the original undirected model. Start with the [English and Russian proof map](eden-v5-map.html), which runs offline. Rebuild instructions and the scope of verification are below.

For a single field of independent rate-one exponential weights on the unordered nearest-neighbor edges of the square lattice, let $T_n$ be passage from the origin to $(n,0)$ and $L_n$ passage to column $n$. On a finite walk, each traversal incurs the original weight of that edge. There is a unique deterministic limit $\mu$ of $T_n/n$ almost surely and in $L^1$. The proof gives

\[
  0.400234241705 < \mu \le \frac{10^{28}}{24395186016480318590202839368}
     < 0.409916939894 .
\]

* `EdenFive.requested_limit` gives the strict submitted endpoints $0.400234239066$ and $0.409916939894$ together with the two modes of convergence.
* `EdenFive.sharper_limit` uses the sharper endpoints above. It includes reciprocal inequalities for the axial speed.
* `EdenFive.million` shows $400234.241705<\mathbb E T_{1000000}<414919.650$. For the same edge weights $395000\le L_n\le T_n\le418000$ has probability at least $0.99998854$ and $389600\le L_n\le T_n\le425250$ has probability at least $1-145/10^{57}$. The marginal windows and separate one-sided bounds have their own declarations.
* `EdenFive.effective` and `EdenFive.converges` give a different family of computable rational intervals. For $L\ge16(r+1)4^r$, the computed upper end is within $2^{-r}$ of $\mu$. The recursion can require exponentially many sets. This theorem does not require convergence of the fixed wall or marked-row witnesses.

See the [original independent definitions](src/AxisIndependent.lean), [literal goals](src/V5Statement.lean), [actual conclusion and axiom reports](reference/logs/ArticleV5.log) and [credits](SOURCES.md). In particular, the upper data come from **lettuceclashroyale-dev**. The stronger lower calculation uses our G01 witness. The physical interpretation and the scope of the two independent numerical audits are explained in [Proof.md](Proof.md).

## Check the archive without Lean

Extract `eden-fpp-v5-lean.zip`. Work from the `proof` directory using a POSIX environment, Python 3.12 with the standard library and SHA-256 tools. Keep the original ZIP. A copy used for verification must contain exactly the listed files outside `work/`.

~~~sh
set -eu
shasum -a 256 -c SHA256SUMS
python3.12 -IB verify.py inputs
python3.12 -IB payload.py
python3.12 -IB verify.py record
python3.12 -IB arithmetic/scalars.py | cmp - arithmetic/scalar-results.tsv
~~~

`inputs` checks the manifest and import plan. The additional `payload.py` binds the distributed texts and the expected recipe outputs to the pinned compilation plan. Once `work/src` exists, it also checks all 585 actual inputs. `record` reads the saved records, checks the logs, dependency hashes, graph and controls, and reports the measured replay time. The [standalone arithmetic](arithmetic/SCALARS.md) recalculates the scalar consequences of the proof inequalities. A record is evidence of an earlier run. The next step actually runs Lean.

## Reproduce from sources

The archive contains **485** input texts, including five compatibility ports, a reconstruction recipe for **100** additional modules and the exact hashes for all **585** compilation inputs. It contains no compiled Lean objects. Obtain [axial-fpp-proof.zip by s-d-h](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip) separately. Its SHA-256 must be `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. The [recipe and license notices](rebuild/ATTRIBUTION.md) give the provenance of every class of reconstructed input. Use the `prepare` command below inside this kit. The optional standalone example in the recipe requires a separate copy or an output directory **outside** the kit.

Use the Lean 4.33.1 distribution at revision `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` including `leanchecker`. Supply an existing built Lake project. The reference environment used the [Left to Solve biology workspace at revision a84d25c5621c](https://github.com/lefttosolve-bio/left-to-solve-biology/tree/a84d25c5621c4f1c416613194da4408ccc15bc2b). Its `lean-toolchain` and `lake-manifest.json` are byte-identical to those here. Its [lakefile.toml](https://github.com/lefttosolve-bio/left-to-solve-biology/blob/a84d25c5621c4f1c416613194da4408ccc15bc2b/lakefile.toml) has SHA-256 `126ee0d8ebaba4c571873cca04eaf259d6067b29ceea47f499a4afcc87e96396`. Only the package libraries are used from that workspace. Its `.lake/packages` must contain clean Git checkouts of the nine revisions in [lake-manifest.json](lake-manifest.json) with the library objects under `.lake/build/lib/lean` in each package that provides them. The script checks revisions and tracked changes, compiler identity, availability of the 91 directly imported libraries and absence of shadowed local modules. The script neither fetches packages nor installs software. Set these paths to your local copies.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-project
export AXIAL_ZIP=/absolute/path/to/axial-fpp-proof.zip
python3.12 -IB verify.py prepare --axial "$AXIAL_ZIP"
python3.12 -IB payload.py
~~~

Choose **one** build mode. For the reference binary fingerprints (Apple silicon), run in stages.

~~~sh
python3.12 -IB verify.py build --jobs 2
python3.12 -IB verify.py audit
python3.12 -IB verify.py replay
~~~

For a single uninterrupted invocation from a clean extraction, use `python3.12 -IB verify.py fresh --axial "$AXIAL_ZIP" --jobs 2` in place of the three stages. The recorded build began with zero local objects. The script can reuse completed strict-mode compilation records on another build invocation if the local checks pass. Replay starts anew every time. A fresh extraction avoids stale outputs after an interruption. The recorded times are in [Verification.md](Verification.md).

With different binaries built at the **same** revisions, use a separate extraction and `python3.12 -IB verify.py fresh --axial "$AXIAL_ZIP" --jobs 1 --portable`. This mode records local binary and object hashes. It retains the source, statement, log, graph, dependency revision and kernel checks. The measured reference run used strict mode. Cross-platform identity of outputs is untested.

During the build the root is compiled from `work/src`. The last step invokes the toolchain's `leanchecker -v --fresh ArticleV5` from `work/obj` with the pinned library search path. The final success line begins `PASS kernel replay`. Inspect the new `work/attempts/fresh-*/pass.json`, `work/attempts/audit-*/summary.json` and `work/accepted/ArticleV5.log`. The recorded [replay](reference/replay.json) and [audit](reference/audit/summary.json) remain unchanged in their separate directory.

## Check the last positive upper contact

After `prepare`, use `python3.12 -IB boundary.py work/src/MoreLayer.lean`. The script reads the actual coefficients of the reconstructed file, evaluates the scalar boundary formula of Section 13 and checks the two signed digit sizes. Its [result](reference/boundary.log) distinguishes threshold 48 at gap 20 from threshold 49. This auxiliary arithmetic verifies the example given the support argument in the paper. The sign proof over the entire bounded domain is part of the kernel replay.

## Check the original submitted pair

[Candidate12926.lean](Candidate12926.lean) is a separate example importing `ArticleV5`. It specializes the conclusion to the two decimals of candidate 12926. Its lower bound follows from G01. After the build, `python3.12 -IB client.py` checks the two statements and compares their types and axioms with the [recorded output](reference/Candidate12926.log). The same command checks the two examples and the stability identity of Section 7.1 in [G01Examples.lean](G01Examples.lean) against their [own log](reference/G01Examples.log). Both clients are outside the 585-module root.

## Compare with the original data

For an additional [G01 operator check](g01/BRIDGE.md) obtain the original [run.py of 11505](https://github.com/astandrik/left-to-solve-biology/blob/54f1ba9968341030b13b621426ee3b92e71c61fb/evidence/eden-fpp-time-constant-z2/astandrik-13/run.py) as a separate file. Use the 485 distributed sources for this command.

~~~sh
export CANDIDATE_11505=/absolute/path/to/astandrik-13/run.py
python3.12 -IB g01/bridge.py --src src --input "$CANDIDATE_11505" | cmp - g01/bridge-result.json
~~~

The separate `eden-12926-checks.zip` recalculates both original candidate endpoints using exact integer arithmetic. The [record](reference/arithmetic-12926.json) gives the digest of that ZIP. The [upper log](reference/original-upper.log) and [lower log](reference/original-lower.log) cover its complete local run. Both original submissions are read as data only. Neither external check forms a hypothesis of the Lean theorems.

## Inspect dependencies

The [expression graph](reference/audit/proof.tsv) distinguishes values and types and retains the owning module of each local declaration. To regenerate the map after source reconstruction, write the new HTML under `work`. The optional browser logic test uses Node.js.

~~~sh
python3.12 -IB viewer/build_map.py --src work/src --graph reference/audit/proof.tsv --out work/map.html
cmp work/map.html eden-v5-map.html
node viewer/test_map.js work/map.html work/src
~~~

All commands assume that you keep the current directory at the kit root after extraction. Verification is local. A successful kernel run does not supply external peer review.
