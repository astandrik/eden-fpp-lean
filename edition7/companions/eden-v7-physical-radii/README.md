# How far can the twelve currents move the price?

This supplement to Section 18 studies the comparison of [justinehler](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1329). Keep the site laws, geometry, masks, remaining coefficients and contact tests fixed. Write x for the twelve integer changes to the eight axial and four rim current numerators on the same grid. The gain g is their weighted sum with weights 1 through 8, then 1 through 4. The speed numerator is N = 244709030338783178 + g. For N > 0 the price is 10^17 / N. R denotes the largest absolute change in numerator units.

## Results and scope

* For every change passing the full sign test, `Port7.Tight.speed` gives N ≤ 244709110505787990. With N positive, `Port7.Tight.floor` gives a price strictly above 0.40864845527536. Compared with 10^17/244709083731903178, improvement is less than 44711/10^12. With R ≤ 1035000000000 it is less than 119/10^12. These are bounds on this procedure. They imply no lower bound for the true time constant.
* `Port7.necessary_radii` proves that a price below 0.40864850 requires R ≥ 1008067821833. Matching the revised numerator requires R ≥ 1010792161688. The actual change has size 1033631834952. The application to the full test requires the separate joint graph described below.
* `Port7.Finite.same_five` proves that the same five values are exact for the seventeen derived inequalities and for the larger list of 75 search constraints. By `Port7.Finite.between` they hold for any feasible set between these two. The full sign system may be more restrictive. Feasibility of the maximizing points is asserted only for the finite systems.

| Quantity | Integer optimum |
|---|---:|
| Largest g without a size limit | 80167004812 |
| Largest g at R ≤ 1035000000000 | 53463793713 |
| Largest g at R ≤ 1000000000000 | 53359999572 |
| Smallest R for a price below 0.40864850 | 1008067821833 |
| Smallest R for N ≥ 244709083731903178 | 1010792161688 |

## Evidence

1. `PortSide7`, `PortTest7` and `SevenGeometry7` retain both orientations, the actual masks and the complete allowed-pair rule. The twelve attempted substitutions of ordinary labels for four scalar codes fail the geometry test. `MoreRows7` and `BorderRows7` derive the ten additional admissibilities.
2. For sixteen contacts, `PortMix7` and `PortMass7` pool the two weighted signals. The proof checks the support of all nonzero masses and retains both factors of 6·10^24. At contact 16, the right code 64650 has a positive first omitted mass. `ClipSignals7` recovers exactly the fifteen retained terms at indices 144 through 158, with their original weights. `ClipBill7` proves the resulting sum is the full contact. There is no renormalization.
3. The `PortCell` modules and the affine lemmas verify the constant and twelve first differences for each contact. Two interval trees in the full-gain dependency contain 188 and 326 nodes. `StrictFamily7` uses a positive linear combination of twelve inequalities to rule out higher integer gains. An earlier selection of twelve rows permits g = 81601359391. Its witness fails the clipped contact, and no point with that gain passes all signs.
4. In `FiveOptima7` the 58 further rows are literal constraints for comparison with the search. The bounds on the full system use only the seventeen contacts formally linked to the physical tests. The separate file `dual/assignment.json` identifies the zero-based indices in `dual/input75.json`. There are 75 addresses and 73 distinct affine forms. The pairs 58,62 and 59,63 coincide. The executable `dual/audit75.py` checks the primal and dual data and matches the witnesses to the reconstructed Lean source. The Lean proofs are independent of the Python checks.
5. `controls/ApplyPhysical7.lean` pairs these conclusions with the unconditional time-constant interval on the strengthened graph. Its `least_radius` compares the achieved size with the least size in the full sign family. The achieved radius is less than 1.02260 times that minimum.

## Reproduction

Use Python 3.12 and the pinned Lean 4.33.1 environment as described by the main proof package. Set `EDEN_LEAN_BIN` and `EDEN_PROJECT` there. Use `verify.py prepare --variant upper` in the main Lean package to prepare `UPPER`. Its sources suffice for this first command. Set `GAIN` to the full path of `eden-v7-full-gain.zip`. Choose a new empty work path `CONTACTS` outside all packages and run in this extracted directory.

~~~sh
python3.12 -IB -S dual/audit75.py
python3.12 -IB -S verify.py "$CONTACTS" both --upper "$UPPER" --gain "$GAIN" --portable
python3.12 -IB -S verify.py "$CONTACTS" check --portable
~~~

The driver reconstructs 102 modules, including 58 from the upper graph and nine from the full-gain package. It builds them in dependency order, checks types and axiom reports, matches 28 deliberately changed statements to independent type outputs, performs 378 exchanges of expected types and runs `leanchecker -v --fresh FiveOptima7`. The check mode rereads the recorded evidence. Use the original profile by omitting `--portable` only with the exact tools and dependency objects. A file named `PAUSE` under `CONTACTS` stops the queue between modules. The kernel replay itself has no on-disk checkpoint.

Set `JOINT` to the main work directory prepared with the default profile (`current`). Complete the `ArticleRim7` replay first. The connector verifies the full replay and all shared objects and exposes each module once. Use the same toolchain and libraries throughout.

~~~sh
python3.12 -IB -S verify.py "$CONTACTS" connect --joint "$JOINT" --portable
~~~

The joint application is checked against those imports. Its proof does not replace the audit of the joint graph. Anton Standrik directed the research. OpenAI Codex developed the formalization. Internal independent work through OpenResearch checked the two orientations, the exact linear programs and the integer witnesses. See the paper for source credits.
