# Seven required contacts at the full gain

This is a local mathematical supplement to Sections 18.2–18.3 of the seventh Eden manuscript.

Consider integer changes to the eight axial and four rim coefficients of [justinehler's comparison, PR 1329](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1329). Keep the other coefficients, insertion laws and admissibility predicate fixed. Require the sign inequality for every admissible pair. Each of the seven unrounded contacts named in seven.json must then be nonnegative. The file gives their primitive affine forms in the twelve changes. The radius of a change is the maximum absolute change in numerator units, with denominator 10^17.

* At the threshold corresponding to a price strictly below 0.40864850, the minimum integer radius for these seven tests is 1,008,067,821,833.
* For a speed numerator of at least 244,709,083,731,903,178, the minimum integer radius for the same seven tests is 1,010,792,161,688. This is four units above the ceiling of the real solution. The revised witness has radius 1,033,631,834,952, less than 1.02260 times this necessary size.

The second minimum is attained by the twelve integers in found-4.json. The proof at the preceding radius uses 24 bounds on translated coordinates, 14 inequalities rounded outwards and a tree of 326 nodes. A node partitions the allowable integers of an integral linear form. Nonnegative linear combinations of the input inequalities with explicit residual estimates justify both ends of every interval. The checker visits each child. The methods used to propose the tree and to search for a witness are outside the proof.

The result concerns a relaxation. The minimizing point for seven contacts is not offered as a witness for the entire upper certificate. It supplies no lower bound on the time constant. The global comparison uses its own proof package. The physical connection of the seven forms is checked by the separate exact program physical.py called by check.py. It reconstructs the rows from the data with all 28,672 subset tests and 126 contact evaluations. The kernel statement concerns the seven literal inequalities. It uses the same Box7.seven for both objectives.

## Reproduce

Use Python 3.12 and the standard library. Keep this directory intact. To check the integer files and the physical interpretation, run

    python3.12 -IB -S check.py

For a clean source build and the proof replay use the pinned Lean 4.33.1 release, revision 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Supply an absolute SDK bin path and an unused work directory outside the archive.

    python3.12 -IB -S check.py --bin "$LEAN_BIN" --work "$NEW_DIR"

The checker tests the expected axiom reports, rejects eight deliberate changes of type, checks StatementFull7 against the imports and runs leanchecker -v --fresh FullGain7. The proof uses Std only. The entry points are Box7.Full.both, Box7.Full.minimum, Box7.Full.witness and Box7.Full.cost_ratio. Verification reads no answer from an optimizer. The files short240.json, limit.json, bracket.json and found-4.json are certificates. Regeneration of the Lean literals is available in emit7.py. The physical reader also uses witnesses from the previous seven-contact package. The SHA-256 manifest covers every file except itself.

Anton Standrik directed the investigation. OpenAI Codex developed the exact tests and their Lean verification. An internal OpenResearch check supplied the real lower bound for the second objective and independently evaluated the contacts. The current changes and the geometry use justinehler's construction, derived in turn from the signed comparison of tanaeem-moosa and the earlier work credited in the article. No external review of this supplement is implied.
