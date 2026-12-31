# Eden FPP · Lean proof for the seventh edition

The default entry point is [ArticleRim7](src/ArticleRim7.lean). In the square lattice each undirected nearest-neighbor edge receives an independent Exp(1) weight. Each traversal pays that same weight. Starting at the origin, write $T_n$ for the passage time to $(n,0)$ and $L_n$ for the passage time to the vertical line at $n$.

Both $L_n/n$ and $T_n/n$ converge almost surely and in $L^1$ to the same deterministic $\mu$. The exact bounds, including the improvement in §18.2, are

$$
\frac{40169171120966}{10^{14}}\leq\mu\leq
\frac{10^{17}}{244709083731903178}<0.40864850.
$$

The [14 checked signatures](reference/Assert7.log) include `EdenArticle7.joint_rim`, strict outward rounding, finite-distance statements at a million steps, an effective rational approximation and simultaneous bounds over positive integer distances. The [model checks](checks/Meaning.lean) identify the undirected cost, product law, mean infimum and tail formulas. The additional result about both fronts for every nonnegative **real** time is `V7Front.revised` in the separate paper supplement. That application imports the default result.

The main numerical arguments are in Lean. A five-bin comparison with the full initial wall gives the left endpoint. The separate six-bin program returns 40169170901641/10¹⁴, a slightly weaker number. The upper proof checks all twelve coefficient changes starting from justinehler's witness. See [credits](SOURCES.md) and [reconstruction and licenses](rebuild/ATTRIBUTION.md).

## Choose one source tree

| Option | Root | Modules | Build outputs | Axiom reports | Purpose |
|---|---|---:|---:|---:|---|
| `current` (default) | `ArticleRim7` | 5,707 | 5,723 | 9,450 | Combined result, denominator 244709083731903178 |
| `upper` | `UpperRim7` | 2,384 | 2,384 | 5,295 | Upper proof alone, same denominator |
| `first` | `ArticleV7` | 6,443 | 6,459 | 9,959 | First pair in Theorem 1, denominator 244709069338783178 |

Give each option a **different work directory**. A name such as `EdenArticle7.upper` can denote different fractions. The build directories and their Lean search paths must stay separate. Tables 4, 5 and 7 and the interactive interval calculator use the first pair. The offline dependency map uses the default graph.

## Read the evidence offline

Use CPython 3.12 on a POSIX filesystem. Run from the extracted ZIP or this proof directory. Preserve the directory as distributed. Code here does not call a package manager or access the network.

~~~sh
python3.12 -IB -S verify.py check
python3.12 -IB -S verify.py reference
python3.12 -IB -S viewer/build_map.py ../eden-v7-reader.html
~~~

Check the outer ZIP against the release checksum before relying on its internal manifest. The first command checks every file, then the selected plan. The second reads the archived compiler and kernel results, all reported axiom lists, independent type queries, negative controls and the full expression trace. This action runs Python only. The third command creates a new, offline HTML file outside this directory. [Map instructions](viewer/README.md) explain the scope and edge labels.

## Prepare the complete source

Supply [s-d-h's original axial proof ZIP v1.0.0](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip) separately. It must be 433,407 bytes with SHA-256 `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. Only the specified data members are read. No script from this archive runs. The default tree combines 5,522 packaged files and 185 files recovered by the pinned recipes. Four licensed ports have a notice on their distribution copies. Only that line is removed from the separate compilation copies after checking the hashes.

Set the following paths to absolute physical paths. Choose a new location for `WORK`, well outside this source package, with room for sources, objects, diagnostics and an extra trace. For the default graph, sources occupy about 1.9 GB and the reference objects about 9.3 GB, before dependencies. The complete calculations take many hours.

~~~sh
AXIAL_ZIP=/absolute/path/to/axial-fpp-proof.zip
WORK=/absolute/path/to/new-eden-current
python3.12 -IB -S verify.py prepare --work "$WORK" --axial "$AXIAL_ZIP"
~~~

The driver checks exact input bytes and import order, whitelists five numeral readers by their hashes, and checks the requested diagnostics and build flags. The [source manifest](inputs.json) is the authority. To use a different tree pass the same `--variant first` or `--variant upper` switch throughout its commands.

## Compile and replay from source

Use Lean 4.33.1 at commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` with the stock `leanchecker`. The toolchain and all nine dependencies are pinned by [lean-toolchain](lean-toolchain) and [lake-manifest.json](lake-manifest.json). Use the actual toolchain directory, excluding toolchain-manager shims. For the portable profile provide an existing Lake project whose dependency checkouts under `.lake/packages` are built at the listed revisions. Use a clean, trusted build of these dependencies. The driver checks Git heads and tracked changes and constructs a new search path. A clean Git head does not authenticate third-party build artifacts.

~~~sh
unset EDEN_PREBUILT
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-project
python3.12 -IB -S verify.py build --portable --work "$WORK"
python3.12 -IB -S verify.py replay --portable --work "$WORK"
python3.12 -IB -S verify.py record --portable --work "$WORK"
python3.12 -IB -S verify.py audit --portable --work "$WORK"
~~~

`full` performs the build and replay together, followed by the audit for `current`. The two other profiles have their own full replay. On the reference machine omit `--portable` and set `EDEN_PREBUILT` instead of `EDEN_PROJECT` to the directory of byte-identical dependency libraries arranged by package name. That mode checks binary identity. Keep one profile for the lifetime of a work directory.

For a short compiler smoke test after preparation, run the following before the complete build.

~~~sh
python3.12 -IB -S verify.py build --portable --work "$WORK" \
  --through Q7SExpand Q7SLiterals X7Labels X7Lex X7MaskRead
~~~

This compiles eight local modules. It provides no verdict on the numerical bounds. For an orderly stop between compilations create a file called `PAUSE` in the work directory. After removing that file, repeat the same build command. Accepted modules must pass their original source, output, log, flag and import checks. The single-root checker cannot checkpoint inside its replay. A previous successful replay is revalidated on subsequent calls. For another independent run start in a new work directory. A failed or incomplete attempt cannot serve as evidence.

## What is checked

* The article application [uses the two derived inequalities](src/ArticleRim7.lean) without a premise supplying numerical values. The lower proof in [LowerV7](src/LowerV7.lean) uses the sector proofs through [Q7TriAll](src/Q7TriAll.lean). It retains the original `EdenSeven.twin` product. The separate [upper theorem](src/UpperRim7.lean) uses the physical comparison and the actual sign checks.
* The independent type queries import only the 102-module closure of `DistanceCentered`. The two envelope functions are defined there directly from the rectangle formulas. [Assert7](checks/Assert7.lean) then applies each real declaration to its expected type. [ExprAudit](checks/ExprAudit.lean) also compares the environment entries. A test file with 41 altered claims must produce matching discrepancies. All 820 pairwise exchanges of the expected errors must be rejected. The deliberately failing files are outside the proof graph.
* The graph audit reads the actual terms exported by [Trace7](checks/Trace7.lean). The [module occurrence check](checks/Owners.lean) distinguishes identical generated equation lemmas. Names, imports or type-only edges alone cannot certify the numerical path. The trace starts from 76 declarations including separate model and diagnostic checks. It includes 1,062,631 local declarations in 5,652 modules. The value closure of the joint theorem alone contains 1,062,377 declarations in 5,642 modules.
* [The recorded outputs](reference/README.md) identify the input, two full-root replays and the separate grouped verification of the first pair. A new `audit` uses the compiled tree. It can be run independently of `replay`. The allowed axiom set for the joint theorem is `propext`, `Classical.choice` and `Quot.sound`. Trace export and inspection are diagnostics only.
* The rational stopping rule concerns enclosing rectangles. The optimized finite comparisons are not assumed to converge as their parameters grow. The supplementary price restrictions apply within a fixed family of currents.

All reported checks are internal. They provide reproducibility evidence and do not constitute external scientific peer review.
