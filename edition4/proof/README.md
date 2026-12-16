# The two-fifths bound in Lean

Proof package for version 4, December 2026. The object of the proof is the [Left to Solve axial Eden problem](https://lefttosolve.com/biology/p/eden-fpp-time-constant-z2). This directory is a self-contained extension of the v4 sources, with a separate upstream dependency described below. No submission is made by the programs in this directory.

[Verification record](Verification.md) · [Russian guide](Proof.md) · [Statement](src/FortyTargets.lean) · [Conclusion](src/Article40.lean) · [Compilation output](reference/logs/Article40.log) · [Dependency paths](reference/audit/dependencies.json)

## Scope

On the square lattice with an independent rate-one exponential weight on each undirected edge, the unique almost sure and $L^1$ limit of $T_n/n$ satisfies

$$
0.400150651079<\mu\le \frac{10^{27}}{2439267478112032667356825409}<0.409959141001622.
$$

The lower bound uses a finite-mixture potential, two signed coordinates and a local error of $10^{-13}$. The stronger lower endpoint $0.400234239066$ in Section 8.2 has an [external integer certificate](external/README.md). It is outside the Lean conclusion. The development does not rely on a verdict from the external program. The base package reproduces the intermediate scalar bound and both upper witnesses. Its ArticleV4 is an earlier module name. Start here with Article40 for the final results.

The new mean estimates for $n=10^6$ are $400150.651079<\mathbb{E}T_n<414962.108$. Two simultaneous inequalities concern the line and point times on **one field of edge weights**.

| Event | Lower bound on probability |
|---|---:|
| $395000\le L_n\le T_n\le418000$ | $0.99998433$ |
| $389600\le L_n\le T_n\le425250$ | $1-10^{-54}$ |

## Read the saved record

Start in a new extraction. Commands below use Python 3.12 with its standard library. Use the interpreter flags exactly as shown. The scripts check inputs before invoking the compiler. A checksum tests consistency with the saved files. It carries no claim of external authentication or peer review.

~~~sh
shasum -a 256 -c SHA256SUMS
python3.12 -IB prove.py sources
python3.12 -IB binding.py
python3.12 -IB scalars40.py
python3.12 -IB coverage40.py
python3.12 -IB envelopes40.py
python3.12 -IB inspect_record.py
~~~

The [offline proof map](eden-lean-map.html) is a searchable view of the verified expression graph. The two lower tabs select the 17 arrays and the five plans. An independent upper tab leads to the 21 groups from #897. The graph distinguishes dependencies appearing in both types and values from those used in only one of them. It includes source text for smaller modules and source hashes for the large arrays. To recompute the map and compare it with the saved file, run the first command below. The optional second command exercises the same offline reader in Node.js.

~~~sh
python3.12 -IB reader40.py eden-lean-map.html
node test-reader40.js eden-lean-map.html
~~~

The short rational calculation reads all 101 transition types, verifies the flat increment bound and recomputes the margins in the final inequalities. The coverage script decodes all 17 supplied matrices, recomputes the aligned minimum and maximum and reads the exact tree and every mask from the Lean inputs. It confirms that all 968,867,328 pairs in the five plans are covered exactly once. It also matches all 4,405 numerical blocks to the source-level declarations. The separate envelope checker uses sparse integer vectors and ordinary matrix products to repeat all 153,320 selected comparisons directly from the Lean literals. It computes each maximum, the attaining indices and the remaining margin. The two coarsened boxes tested in PriceNegative fail here as well. The record reader validates the archived module and import commitments, compiler logs, axiom reports, literal consumers, proof-value paths and checker exit. These checks can run without a Lean installation. They do not replay any proof.

## Finer external bound

Run the separate standalone verification in the same directory.

~~~sh
python3.12 -IB external/run.py
~~~

These three files are byte-identical to [candidate 11505](https://github.com/astandrik/left-to-solve-biology/tree/54f1ba9968341030b13b621426ee3b92e71c61fb/evidence/eden-fpp-time-constant-z2/astandrik-13). Only the lower endpoint is new in this interval claim. The upper value of 503/1000 in that file is the benchmark specified by the problem. Theorem 1 obtains its substantially tighter upper endpoint from #897, separately.

The source audit in binding.py reads literal data without executing the program. It reconstructs all 101 transition types, 3,025 mixture weights, 88 aligned profiles and the join, flux and skew tables. This establishes provenance and orientation. The marked inequalities in the Lean package are verified from the tables themselves.

## Rebuild from source

Use a Unix environment with Git, Python 3.12 and the official distribution of Lean 4.33.1, commit **819816b2e0a3bf405af45ae5c7af2491d8f5bee6**, including leanchecker. Supply a locally built Lean project with all nine packages pinned as in the v4 kit. The pinned manifest and specific requirements are in [the repackaged foundation ZIP](base/foundation.zip), under the paths eden-fpp-v4/kit/lake-manifest.json and eden-fpp-v4/README.md.

Supply the original [s-d-h v1.0.0 axial proof archive](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip), SHA-256 **99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7**. The scripts use local inputs and do not install packages or fetch files.

~~~sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/pinned/project
export AXIAL_ZIP=/absolute/path/to/axial-fpp-proof.zip
python3.12 -IB prove.py prepare --axial "$AXIAL_ZIP"
python3.12 -IB prove.py base
python3.12 -IB prove.py build
python3.12 -IB prove.py check
python3.12 -IB prove.py audit
python3.12 -IB prove.py replay
~~~

Preparation extracts the pinned base under work, materializes the earlier upper witnesses and verifies the input numbers. The next step invokes the v4 proof build. It can take hours. The extension build checks the selected imports for each module before compiling it. The default is one compiler. The option **--workers 2** or **--workers 3** on the build command permits a bounded group of independent modules. Each has a single Lean thread. The machines and memory limits used for this investigation need not be typical.

The build is resumable. Place an empty file named STOP in the work directory to finish the current batch and stop before the next. Move the marker aside to resume with the same build command. A failed module without a complete record stays in the attempts directory. If a process is interrupted between the final object rename and receipt write, preserve the incomplete folder for diagnosis and start with a clean extraction.

The audit first elaborates 22 terms using the target module alone. It then tests three consumers against the exact assertions and 19 altered statements. Every expected diagnostic is bound to its original and altered types. The original v4 visitor performs a separate expression traversal. The traversal records the edges of types separately from proof values. The audit also deletes required dependencies in memory to ensure the checks detect missing evidence. The last command runs **leanchecker -v --fresh Article40**, including the imported closure. It requires an uninterrupted session. An existing successful receipt is validated on re-entry. A different extraction with an empty work directory gives an independent run.

## Proof index

| Question | Entry point |
|---|---|
| Which limit and which events? | [FortyTargets](src/FortyTargets.lean), [Article40](src/Article40.lean) |
| How is a row read, and how are contacts summed? | [Machine40](src/Machine40.lean), [Abstract40](src/Abstract40.lean), [Current01](src/Current01.lean) |
| Why do finitely many comparisons suffice? | [Finite40](src/Finite40.lean), [Ends40](src/Ends40.lean), [Planes01](src/Planes01.lean) |
| How do matrix entries encode a physical contact? | [MatrixPrice01](src/MatrixPrice01.lean), [IntImpulse01](src/IntImpulse01.lean) |
| Why is modular arithmetic sound at the last digit? | [Magnitude01](src/Magnitude01.lean), [CheckRow01](src/CheckRow01.lean), [RejectBoundary01](src/RejectBoundary01.lean) |
| Which arrays satisfy both requirements? | [Joined01](src/Joined01.lean), [TablesChecked01](src/TablesChecked01.lean) |
| What is shared between gaps 4 through 16? | [SpreadRows01](src/SpreadRows01.lean), [SpreadCertified01](src/SpreadCertified01.lean) |
| What pays for rounding? | [ProjectionBound01](src/ProjectionBound01.lean), [PriceEnvelope](src/PriceEnvelope.lean) |
| Where does the strict inequality enter? | [FlatSharp01](src/FlatSharp01.lean), [RejectSharp01](src/RejectSharp01.lean) |
| Which bounds apply at axial distance $10^6$? | [Million40](src/Million40.lean), [Margins40](src/Margins40.lean), [FromVerified40](src/FromVerified40.lean) |

Every numerical claim used by the extension has Lean source. The trusted mathematical inputs are those of the Lean kernel and the three standard axioms reported by the final theorems. The extension does not import a verdict from a search program, the earlier numerical note, the project journal or an OpenResearch run. The bundled test-only modules are outside the final proof closure.

## Provenance

Anton Standrik chose the objective and directed the work. Codex developed the two-mark construction, numerical search, proof implementation and documentation. Separate agents and OpenResearch performed internal checks of the reduction, arithmetic and statement. These checks are distinct from external scientific review.

The upper witness comes from [mrcoven94, #897](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/897) at revision 01076768b5e1e09e7c9d20813cb58a8aff5c82ad, building on [s-d-h, #735](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/735) and the earlier [#839](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/839). The upper and lower bounds have different certificates. The proof reuses the v4 identification of both constructions with the same lattice model. The v4 archive retains its own source index and attributions. All earlier releases are preserved.

## Coverage of the foundation

The inner archive keeps all 226 build inputs unchanged. Its packaging omits the earlier manuscript, revises the guide and checksums and includes a scope note. Theorem 3 on rectangle approximation belongs to the earlier ArticleV4 replay. In the extracted foundation, see extended/new/ArticleV4.lean and reference/897/ArticleV4.log for IndependentAxis.enclosure. The Article40 replay covers the two-mark extension used in Theorems 1 and 2.
