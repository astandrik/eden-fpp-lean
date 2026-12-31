# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

Anton Standrik · Version 7 · AI Track · December 2026

On undirected square-lattice edges with independent rate-one exponential weights, the main bound is **40169171120966/10¹⁴ ≤ μ ≤ 10¹⁷/244709083731903178**. See [the combined statement](statements/ArticleRim7.lean), [the 14 checked signatures](statements/current/Assert7.log) and [the common event in real time](time/src/RimTime7.lean). The first comparison in Theorem 1 has denominator 244709069338783178. Its tables retain those rates.

The [manuscript source](eden-fpp-v7.tex) includes acknowledgments, model definitions and references. The [reference field](statements/AxisIndependent.lean) has one independent exponential weight of mean one for each unordered edge of the square lattice.

The [reproduction guide](REPRODUCE.md) starts with checks that need only this ZIP. The [software release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v7) includes the larger proof and numerical packets.

## Finding a Lean reference

The [Lean source index](lean-index.tsv) gives the page, printed label, full name, tree, path, line for a declaration, and SHA-256. It lists all 219 printed locators. The dependency map in the release follows references in the revised proof.

* **first** selects the reconstructed working tree of `verify.py prepare --variant first` for Theorem 1. Use this version of `W7Data` and `W7Gauge` for Sections 11 and 12.
* **current** selects the default reconstructed tree for Section 18.2. Read `EdenArticle7.upper` in [UpperRim7](statements/UpperRim7.lean) for this price. Several names occur in both trees. Do not combine their imports.
* **supplement** paths start here. The [numeric extract](parameters.json) contains the revised data. With both source trees available use `python3.12 -IB -S locators.py "$FIRST" "$JOINT"` to check the whole index.

## A common event at the strengthened rates

The primary result [ArticleV7](statements/ArticleV7.lean) and its revision [ArticleRim7](statements/ArticleRim7.lean) concern all positive integer distances. [RimTime7](time/src/RimTime7.lean) combines the revised result with [Shared7](checks/Shared7.lean) to cover all nonnegative real times as well, on one event for each choice of the probability budget. The separate statement [RimRead7](time/src/RimRead7.lean) defines the reachable sets by finite walks. The [eight-module reproduction guide](time/README.md) explains the import-relative checks. They supplement the 5,707-module joint graph.

[Current sets](current-sets.json) distinguishes the numerical input in reference [21], the changes of Section 12 and the separate changes of Section 18.2. Each set has eight axial and four rim coefficients. Run `python3.12 -IB -S compare_currents.py` to recover all three from the supplied data. With both integer archives in the parent directory, `python3.12 -IB -S compare_currents.py ..` also recounts the vectors and assigned prices directly from their encoded partitions. Its output should match `current-sets.json`. The integer programs themselves check the signs.

## Small checks

Python 3.12 and the standard library suffice for the following commands. They use no network services.

~~~sh
python3.12 -IB -S rational.py
python3.12 -IB -S anytime.py
python3.12 -IB -S anytime.py 1 50 1000 1001 1000000
python3.12 -IB -S anytime.py --lean 1 50 1000 1001 1000000
python3.12 -IB -S fronts.py
python3.12 -IB -S fronts.py 0 733 999.99 1001 1000000
python3.12 -IB -S fronts.py --lean
~~~

* `rational.py` checks the two readouts, comparisons to the input claims, the mean and four joint windows, and the small rectangle example. See [small.json](small.json). The script does not use the stored answers as inputs.
* `anytime.py` supplies integer lower and upper times under the fixed rate hypotheses of Theorem 1, at a simultaneous failure budget of 10⁻⁵. The default input gives Table 4. See [six.json](six.json). The ratio of the times to distance approaches the two fixed bounds. The convergent construction uses the rational rectangles as in Section 17.1.
* The `--lean` option prints source for the arithmetic checks. Check each new output in Lean. [LogSplit7](checks/LogSplit7.lean) controls small arguments and [ShortRange7](checks/ShortRange7.lean) tests distances 50 and 1001. Integer lower zero is used when the test does not certify a positive integer. The real lower threshold is strictly positive.
* `fronts.py` inverts two decisions about travel times. The reached point must have upper time at most t. The excluded line must have lower time strictly greater than t. Keep the time comparison rational even when the desired position is an integer. For example, at one million the lower time certificate for line 2,516,545 is 1,000,000.01. The same file also handles time zero directly. All reported positions are inclusive. The [six spatial enclosures](fronts.json) use the same event as Table 4. The default output with `--lean` regenerates [FrontRows7.lean](checks/FrontRows7.lean).
* [ChosenDistance7](checks/ChosenDistance7.lean) proves the unconditional selection result with elementary rates and rational rectangles. A single event controls all positive distances on the same edge field. It gives no conditional coverage guarantee after conditioning on the observed distance.

## Order of substitutions

The arithmetic check in [payments.py](payments.py) parses the data in the six-bin ZIP, without running the program inside it. From the 392 stored laws it reconstructs the price probes and compares the 416 resulting minima to [the table used in Lean](tables/Q7TiltCode.lean). It counts the failed probes if the old gains are kept. It also evaluates both sides of (13) before and after the change of input in Section 7.5. The exact differences are stored as numerator and denominator pairs in [payments.json](payments.json). The example concerns the local formula. It makes no assumption about the occurrence of that input along the random process.

~~~sh
python3.12 -IB -S payments.py ../eden-lower-40169170901641.zip
~~~

## Scope and independent checks

The lower rates of the two calculations are deliberately different. The five-bin full wall uses 40169171120966/10¹⁴. The separate six-bin program uses 40169170901641/10¹⁴ and a narrower starting set. Its successful sandbox run checks the arithmetic. Its analytic comparison and its numerical screens remain subject to review. The upper comparison in Theorem 1 uses 10¹⁷/244709069338783178. Section 18.2 uses 10¹⁷/244709083731903178. The external arithmetic programs are outside the Lean proof. The six-bin [Left to Solve candidate 22165](https://github.com/astandrik/left-to-solve-biology/commit/9a2d336f77e93114e61a24384a3232f9976f8529) has the same executable and claim as the local archive. Its README adds the comparison with PR 1423.

Theorem 1 uses [ArticleV7](statements/ArticleV7.lean), [LowerV7](statements/LowerV7.lean) and [UpperV7](statements/UpperV7.lean). The revised proof uses [a shorter LowerV7](statements/current/LowerV7.lean) at exactly the same threshold. The [dimensions and signs](statements/current/Q7TriAll.lean) are obtained from 17 sectors. The original convolution remains in use. The [model checks](statements/current/Meaning.lean) expand the cost, the limit and the time estimates. The 32 auxiliary files in `checks/` use the first tree. See the main package for their import order and logs.

The input methods are due to [justinehler, PR 1329](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1329), [mocca95, note 21554](https://github.com/mocca95/left-to-solve-biology/tree/4deb054ed704114944e0cb2700e8db3b7fef70f5/evidence/eden-fpp-time-constant-z2/mocca95-1) and the contributors listed in Section 19. This revision includes new payments, revised current coefficients and proofs. OpenAI Codex assisted with the mathematics, software and writing under Anton Standrik’s direction. OpenResearch was used for independent internal checks. These are not external peer review.

The separate `UpperRim7` replay covered 2,384 modules. The 6,443-module `ArticleV7` was checked in groups. This supplement does not claim a single fresh replay of that earlier root. See the main package for the distinct `ArticleRim7` graph and the exact scope of verification.

## Related files

| Companion | SHA-256 |
| --- | --- |
| eden-v7-chronology.zip | `84ddc1e2333e8ed68e2a779b0a2d5ec1a468b886badf457f9d9ba2cb5e4db4ff` |
| eden-v7-choice.zip | `96f808cae0a0563af96411188f9b7eac69e6f25e7a41fa7933d2a2fadbefe718` |
| eden-v7-distances.zip | `3e54e58d28a2c2ffc1703068d8ef551789f73ed510dc3fcf7117a88040e1d8f9` |
| eden-lower-40169170901641.zip | `b9515feeab267c2197507d1bcb4fc9caa43d458bf7f303ff12e2049e49f56923` |
| eden-upper-244709069338783178-integer.zip | `81444ddf44b780d28cdeb5c3e8165382601b40752286c4dbfbfce3c8dc47a0bf` |
| eden-v7-full-gain.zip | `da27508de34c8088d0bda6b84930157abbabe424591364f5a9668c149a4e3b11` |
| eden-v7-intervals.html | `83672d897c1d5d5e3882c5447dfcf177d2c9dd97f62847a9d25e7417c0a1c4b3` |
| eden-v7-verify-intervals.py | `e84efb4a62e954867622f237f95b9779273f5e5961cd9492b7afdf198441ec6a` |
| eden-v7-currents.zip | `2d3c3d339a58293d21ab6c1ea7cad857606b462105bbaca54b72dcd1705c7bee` |
| eden-v7-sparse.zip | `7e90dce925eb4f1bdaeafb6d0c956de7f612646085ed7af0b23df4eaa4f6d6b3` |
| eden-v7-landmarks.zip | `87a82802c4a4b267ac8f46783baa9f80e67c04e1a5cca20a9bd85aaedc9ede34` |
| eden-v7-extra-contact.zip | `a4793f16269de908606ec682267fd54b80c354131259350cf896093c5f71d1b3` |
| eden-v7-physical-radii.zip | `a0662bcb4f3eea5c6346b658684c537a3db383e30bb278e0894f9c19c457b701` |
| eden-v7-radius.zip | `58fc0216b620eb7c887e8c131d33f64d48bb3774c391eabfa09d9b09ec188b7d` |
| eden-v7-check-contacts.py | `c1f06eb6e8593c8ab28e879dca8af7ce1aa9be8179141ebe579338de888b4b13` |
| eden-upper-244709083731903178-integer.zip | `9fb747a13091917c0932527d00007488a2dfaa6302f1b3f3868a3df8a2b28511` |


## Rebuild the PDF

Extract this ZIP into an empty directory. Keep the original ZIP alongside that directory. Leave the extracted files unchanged. Run the following command from the extracted directory, using Python 3.12 with pypdf 6.21.4 and Tectonic 0.17.0 with cached fonts. Use physical paths without symbolic links. The output directory must be new and outside the extracted source tree.

~~~sh
python3.12 -IB reproduce.py ../eden-fpp-v7-supplement.zip ../rendered
~~~

The rebuilt document is in `../rendered/rebuilt.pdf`. The TeX source embeds this exact ZIP if present. `attach.py` also registers it in the PDF attachment panel. The build epoch is fixed at 30 December 2026 UTC. Binary equality depends on the precise TeX engine, fonts and PDF tools. The original reference check compares the bytes of both PDF builds and verifies the extracted attachment.


## Additional current changes

Use separate source roots, object directories and `LEAN_PATH` settings for `ArticleV7` and `ArticleRim7`. Several module names coincide. In particular `EdenArticle7.upper` has a different numerical type in each tree. The combined result for the new rate is `EdenArticle7.joint_rim` in `ArticleRim7`.

[Left to Solve candidate 22239](https://github.com/astandrik/left-to-solve-biology/commit/ea7a125c0040b7586f3b02e620bf318d6b5acf57) checks the upper endpoint of Section 18.2. This is a separate computation with one-sided bounds for binary64 roundoff. The Lean development checks integer inequalities. Neither route requires a verdict on the other.

Run `python3.12 -IB -S match_upper.py` to compare the 12 changes, 135 stencil values, 33 auxiliary coefficients and 18,799 matrix entries with the numeric extract. The program parses the [candidate](upper/README.md) as data. Passing the reconstructed `"$JOINT/src"` as an extra argument checks the extract against the exact `W7Data` and `W7Gauge` Lean sources. The authors of the input constructions are credited in the manuscript and in the release.

Sections 18.2 and 18.3 have separate proof files. The prices used in the tables for the four main results stay fixed. Run `python3.12 -IB -S currents.py` to verify the new price, all twelve entries, the strict threshold and the seven addresses. The local copies in `statements` show the exact declarations. The dependency closures reside in the companion proof packages.

Run the following checks from the extracted supplement, with the two listed numerical archives in its parent directory.

~~~sh
python3.12 -IB -S check_contacts.py ../eden-upper-244709069338783178-integer.zip
python3.12 -IB -S check_contacts.py ../eden-upper-244709083731903178-integer.zip
~~~

The script accepts only the two specified archive hashes. It recomputes the eight possible signatures, verifies all profiles against the uncompressed four-row rule, checks the actual aligned masks and recounts the permitted pairs independently. See `coverage-old.json` and `coverage-d21.json`. The count includes every label and slide, including duplicates. The separate integer programs test the projection signs. Each numerical archive contains its own build instructions.

For both target gains in Section 18.3, extract `eden-v7-full-gain.zip` into a fresh folder and use `python3.12 -IB -S check.py --bin /path/to/lean-4.33.1/bin --work ../new-gain-work`. The full replay checks `Box7.Full.both` in [FullGain7](statements/FullGain7.lean) on the same seven forms. [The independent statement](statements/StatementFull7.lean) spells out the higher objective and verifies the comparison with the actual coefficients. At the second target the proof covers all 325 branches of a 326-node tree.

The archive `eden-v7-radius.zip` proves the gain and radius on the seven literal inequalities in `seven.json`. It also reconstructs those inequalities in Python. Feasibility for this subset gives no sufficiency result for the other contacts.


For the comparison between the actual perturbation and the minimum forced by seven tests, run the command below with the real Lean 4.33.1 executable directory. It verifies the five modules from the pinned radius packet plus `CurrentRadius7` and runs a fresh replay of the enlarged closure. This check concerns the size of a change in the current coefficients.

~~~sh
python3.12 -IB -S verify_current.py /path/to/lean-4.33.1/bin ../eden-v7-radius.zip
~~~


## Limits of the twelve-current comparison

Sections 18.3.1 and 18.3.2 give the same five exact integer optima on 17 and on 75 working constraints. They bound the improvement available by changing only twelve currents. The lower limit on the upper price conveys no lower estimate on the time constant. Feasibility at a finite optimum does not guarantee all physical signs.

Run the first check directly from this supplement without installing Lean. For the second, set KIT to the directory extracted from `eden-v7-physical-radii.zip` and CONTACTS to the proof work tree reconstructed according to that companion's README.

~~~sh
python3.12 -IB -S constraints/audit75.py
python3.12 -IB -S physical_review.py "$KIT" "$CONTACTS"
~~~

[Arithmetic](constraints/audit75.py) checks the primal and dual data and all 199 nearby roundings in the smaller system. [Independent reconstruction](physical_review.py) reads the model data in the 102 sources, recovers all 975 coefficients of the 75 normalized forms and checks both branch trees, the geometry and the order of the published coordinates. It reads the TeX file and verifies the entries of the tables. It uses integers and rationals for comparisons. Figures printed as floating-point numbers illustrate the scale. [Recorded output](constraints/review.txt) is supplied for comparison. Neither check executes Lean.

The Lean proof derives 17 physical inequalities, including one truncated contact, and uses the additional 58 as literal constraints. [PortTest7](statements/PortTest7.lean) defines the full physical test. [StrictFamily7](statements/StrictFamily7.lean) gives a uniform limit and a counterexample to sufficiency of the first twelve-contact selection. [FiveOptima7](statements/FiveOptima7.lean) provides the five witnesses and their optimality. [ApplyPhysical7](statements/ApplyPhysical7.lean) takes its revised time bound from ArticleRim7. Use the companion's connect stage only after checking its two separate inputs.

The reconstruction prints its final PASS only after checking the extra contact. Require exit code zero. This arithmetic review is separate from the Lean checks and their single-root replay records.

## Adding the same contact to each list

Section 18.3.3 checks the effect of adding the admissible pair (1,8,8,38673,35953) to the two finite systems. In this comparison all row labels are indices in [input76.json](extension/input76.json). The maxima now differ by 46,229,801 in the gain numerator. [ContactSplit7](extension/source/ContactSplit7.lean) shows that every maximizer on the 18 rows violates index 14 of the 76. This also rules out attaining the original unrestricted 75-row optimum on the full sign system.

For the arithmetic, run `python3.12 -IB -S extension/arithmetic.py`. The separate reconstruction using `physical_review.py` includes this address, the other two additional physical rows, both dual identities and the separation witness. For the complete proof follow the [extension README](extension/README.md). The following commands use KIT and CONTACTS as above and a new work directory EXTRA outside the extracted supplement. They check the parent's hashes and compile seven new modules, then replay all 109 modules from an empty kernel environment.

~~~sh
python3.12 -IB -S extension/verify_split.py "$KIT" "$CONTACTS" "$EXTRA" --portable
python3.12 -IB -S extension/verify_split.py "$KIT" "$CONTACTS" "$EXTRA" --portable --check
~~~

Keep the same profile and source directories for both commands. The final argument `EXTRA` is a new, separate directory. A log left without a matching JSON record may require a fresh directory for this step.

## Choosing up to 41 distances in advance

The refinement of Theorem 4 in Sections 18.4 and 18.5 uses the two original rates of Theorem 1. The program reads no large certificate. It checks the 18 prescribed distances used by Table 7 and leaves 23 more choices available. The probability statement fixes the set of marked distances before observing the field. The distance or time to read on the resulting event may be chosen afterwards.

~~~sh
cd landmarks/data
python3.12 -IB -S landmarks.py | cmp - witnesses.json
python3.12 -IB -S check.py --compare | cmp - comparison.json
python3.12 -IB -S make_rows.py | cmp - ../MarkRows7.lean
~~~

In `witnesses.json` the field `z` is the rational ceiling used by the numerical tests. The exact theoretical value is log(2²⁴). The 117-module companion `eden-v7-landmarks.zip` contains the general proof and the numerical application under two explicit rates. `AllRates7` gives one event for every valid rate pair. `UseMarks` additionally imports the main proof to supply the numerical endpoints. The choice of 41 is sufficient under the stated estimates. No optimality claim is made.
