# Reproduce the seventh edition

The article gives two upper comparisons. The main combined Lean theorem uses **40169171120966/10¹⁴ ≤ μ ≤ 10¹⁷/244709083731903178**. The first pair in Theorem 1 has denominator **244709069338783178** and supplies the rates in Tables 4, 5 and 7. Never mix modules or compiler outputs from the two trees.

The PDF contains the small supplement. The other files are available in the [GitHub release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v7). You can verify the small calculations without a Lean installation. For a full build, use the sections below in order.

## 1. Article files

Use CPython 3.12 and a POSIX filesystem. Start in the directory containing the original ZIPs. Choose unused physical paths with no symlinks. Keep all extracted directories unchanged. Check the outer manifest if you have downloaded all the release files.

~~~sh
set -e
ROOT=$(pwd -P)
SUP="$ROOT/supplement"
unzip -q "$ROOT/eden-fpp-v7-supplement.zip" -d "$SUP"
(
  cd "$SUP"
  shasum -a 256 -c SHA256SUMS
  python3.12 -IB -S check_examples.py
)
~~~

The example checker covers the mean and probability arithmetic, the small rectangle, selected distances, a twelve-entry change of currents, and the two finite optimization problems. For a byte comparison of the PDF, use a Python environment with pypdf 6.21.4 and a local Tectonic 0.17.0 installation with fonts and packages cached. The output directory must be new. The build embeds the unmodified supplement ZIP.

~~~sh
(cd "$SUP" && python3.12 -IB reproduce.py ../eden-fpp-v7-supplement.zip ../rendered)
cmp "$ROOT/eden-fpp-v7.pdf" "$ROOT/rendered/rebuilt.pdf"
~~~

The byte comparison applies to the specified environment. Engine, library or font differences can change the PDF bytes. See `README.md` in the supplement for the per-table arithmetic checks.

## 2. Read the archived proof

~~~sh
PROOF="$ROOT/proof"
unzip -q "$ROOT/eden-fpp-v7-lean.zip" -d "$PROOF"
(
  cd "$PROOF"
  python3.12 -IB -S verify.py check
  python3.12 -IB -S verify.py reference
  python3.12 -IB -S viewer/build_map.py ../rebuilt-map.html
)
~~~

This is an offline inspection of the stored evidence. It checks both ends of the interval, the archived compiler and kernel records, the independent types and the proof paths. The map opens in a browser without a server. It is a rendering of the trace. It has no role in Lean.

## 3. Reconstruct the source trees

Get [axial-fpp-proof.zip v1.0.0](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip) separately from s-d-h. Its required SHA-256 is `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. Keep the external file unmodified. The recipe reads specified texts from it without running its programs.

~~~sh
AXIAL_ZIP=/absolute/path/to/axial-fpp-proof.zip
JOINT="$ROOT/current-work"
FIRST="$ROOT/first-work"
UPPER="$ROOT/upper-work"
(
  cd "$PROOF"
  python3.12 -IB -S verify.py prepare --work "$JOINT" --axial "$AXIAL_ZIP"
  python3.12 -IB -S verify.py prepare --variant first --work "$FIRST" --axial "$AXIAL_ZIP"
  python3.12 -IB -S verify.py prepare --variant upper --work "$UPPER" --axial "$AXIAL_ZIP"
)
(cd "$SUP" && python3.12 -IB -S check_examples.py --trees "$FIRST" "$JOINT" --assets "$ROOT")
~~~

For just the main theorem you need only `JOINT`. To check every manuscript locator and both pairs of rates, use `FIRST` too. The last command also needs the lower and both upper integer archives. The upper subset `UPPER` supplies a separate source tree for the contact checks. Its module records must match their counterparts in `JOINT`.

## 4. Rebuild from source with Lean

Use Lean 4.33.1 at commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`. Supply the toolchain's own `bin` directory and a clean Lake project with built dependencies at the nine revisions in `proof/lake-manifest.json`. The scripts do not install Lean or download packages. Complete builds take many hours. See the proof README for a short smoke test and the binary-identical reference profile.

~~~sh
unset EDEN_PREBUILT
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/built-lake-project
(
  cd "$PROOF"
  python3.12 -IB -S verify.py full --work "$JOINT" --portable
  python3.12 -IB -S verify.py record --work "$JOINT" --portable
)
~~~

A successful `full` here compiles the 5,707-module graph, checks it with `leanchecker -v --fresh ArticleRim7` and runs the independent audit. The driver validates a completed replay instead of silently repeating it on an unchanged work directory. The §18.2 upper-only proof can be built separately with `verify.py full --variant upper --work "$UPPER" --portable`. For the optional historical tree use `verify.py full --variant first --work "$FIRST" --portable`. The author records for that earlier tree are grouped checks.

## 5. Joint event in distance and time

The theorem `V7Front.revised` uses the final rates. Its statement includes all positive integer distances and all nonnegative real times on one event for each fixed failure budget. The application checks eight additional modules relative to the completed combined result.

~~~sh
TIME_WORK="$ROOT/time-work"
(
  cd "$SUP/time"
  python3.12 -IB -S verify_time.py "$JOINT" "$TIME_WORK" --portable
  python3.12 -IB -S verify_time.py "$JOINT" "$TIME_WORK" --portable --check
)
~~~

The distance, choice, chronology and landmark packages contain smaller independent arguments. Each has its own README. Their small proofs either use general rate hypotheses or give elementary rates. The application of the numerical prices is a separate step.

## 6. Physical reachability and the extra contact

The first command in each group below checks the numerical data. `both` reconstructs and builds 102 modules and replays `FiveOptima7` from an empty environment. `connect` checks the application against the revised joint proof. The extension uses its own 109-module replay. Keep the three work directories.

~~~sh
KIT="$ROOT/radii"
GAIN="$ROOT/eden-v7-full-gain.zip"
CONTACTS="$ROOT/contact-work"
EXTRA="$ROOT/extra-work"
unzip -q "$ROOT/eden-v7-physical-radii.zip" -d "$KIT"
(
  cd "$KIT"
  python3.12 -IB -S dual/audit75.py
  python3.12 -IB -S verify.py "$CONTACTS" both --upper "$UPPER" --gain "$GAIN" --portable
  python3.12 -IB -S verify.py "$CONTACTS" check --portable
  python3.12 -IB -S verify.py "$CONTACTS" connect --joint "$JOINT" --portable
)
(
  cd "$SUP"
  python3.12 -IB -S physical_review.py "$KIT" "$CONTACTS"
  python3.12 -IB -S extension/verify_split.py "$KIT" "$CONTACTS" "$EXTRA" --portable
  python3.12 -IB -S extension/verify_split.py "$KIT" "$CONTACTS" "$EXTRA" --portable --check
)
~~~

The package `eden-v7-extra-contact.zip` is identical after extraction to the `extension` directory of the PDF supplement. The limits on the twelve-current family constrain a specific method of deriving upper bounds. They give no lower bound on μ.

## 7. Standalone arithmetic

From the release directory on macOS, use a C++20 compiler with signed 128-bit integers and Python 3.12. For Linux the individual READMEs describe the shared-library flag change. Each run checks every matrix, so allow tens of minutes on a desktop CPU.

~~~sh
for N in 244709069338783178 244709083731903178
do
  unzip -q "$ROOT/eden-upper-$N-integer.zip" -d "$ROOT/numeric-$N"
  (
    cd "$ROOT/numeric-$N"
    mkdir tmp
    c++ -std=c++20 -O3 -dynamiclib -o tmp/verify.dylib tools/verify.cpp
    python3.12 -IB -S tools/direct_replay.py
  )
done
~~~

The separate lower program uses Python 3.12 and NumPy. It evaluates **40169170901641/10¹⁴** with a six-bin comparison. The Lean lower proof uses **40169171120966/10¹⁴** and five bins. The third program in the supplement, `upper/run.py`, is the directed-rounding candidate for the same improved upper endpoint. The ancillary endpoints in the candidate claims belong to those submissions only.

~~~sh
unzip -q "$ROOT/eden-lower-40169170901641.zip" -d "$ROOT/numeric-lower"
python3.12 -IB "$ROOT/numeric-lower/evidence/eden-fpp-time-constant-z2/astandrik-15/run.py"
~~~

All checks require a zero exit status. A successful arithmetic run does not in itself prove the geometric comparison or the passage-time limit. For those implications follow the Lean graph.
