# Upper comparison for the sixth edition

## Authors, data and mathematical contributions

The upper rate \(244506386786418781/10^{17}\), the resulting upper bound \(10^{17}/244506386786418781\), the numerical row and convolution operators, the shift coefficients and the additional current and bond constructions are due to **s-d-h**, [Left to Solve pull request 1184](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1184), [revision 44683b45e54f364924a109173fddf13a7e4244c9](https://github.com/s-d-h/left-to-solve-biology/commit/44683b45e54f364924a109173fddf13a7e4244c9). The upper witness was read from the embedded numerical data in that revision. The submitted Python program was neither imported nor run in the physical comparison.

The Lean work builds on [Anton Standrik’s v5 proof](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v5). Its MoreLayer module credits **lettuceclashroyale-dev**, Left to Solve candidate 12926, revision 080b1a4ed69f8b1188de5890f33208090f38f597. It also credits the arithmetic framework of **mrcoven94** ([897](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/897), [1014](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1014)) and **s-d-h** ([735](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/735)). The older notices for the unchanged probability, geometric and arithmetic layers remain applicable. The module names containing 897 in the v5 source reflect the earlier scheme. The numerical inputs used here come from 1184.

The v6 development was carried out with OpenAI Codex under Anton Standrik’s direction. It realizes the new eleven-mask comparison on the actual square lattice and corrects the endpoint and separation arguments. It also checks a modified witness in which the optional oriented arrays \(M_0,M_L,M_R\) are identically zero. The speed is unchanged. W6Reduction preserves the original oriented formula under its own finite sign condition. W6Uncharged uses the zero-array formula and a separate finite test. The packed arithmetic, lower comparison sheets, new comparison tests and the Lean implementation of those arguments belong to the v6 work. Internal OpenResearch checks supplied the nonvanishing examples formalized in W6RimExample and W6RimReal. These checks form part of the authors’ verification.

## Source adaptations from v5

The table gives module stems. A listed source can contribute definitions, statements, proof text or the implementation pattern of a related lemma. The first two rows apply the stated prefix substitution to each suffix. The v5 modules used as unmodified dependencies retain their original names. They are listed separately in the build manifest.

| v6 destination | v5 source |
| --- | --- |
| W6 with suffix Barrier, Symmetric, ClockBridge | The same suffix with no prefix |
| W6 with suffix Pairing, Address, WalkMatrix, Sites, SiteLaws, Commutation, Records, RowOps, Contact, Separated, Atoms, Endpoints, Mixtures, Labels, Reconstruction, ConeTable, Preserve, Potential, Padding, Moments, Profiles, Arrows, Counting, Updates, States, Sides, Increments, Execution, Axial | More with the same suffix |
| W6Data, W6Layer | MoreLayer |
| W6PackTools | MorePackTools, MoreRay, MoreRightData, MoreInterlace, MorePacking |
| W6Parameters | MoreParameters, MoreMagnitude |
| W6Matching | MoreMatching, MoreWindows |
| W6Bounds, W6Magnitude | MoreMagnitude |
| W6Seed | MoreLayer, MorePackTools |
| W6AxisRay | MoreEncode, MoreRay |
| W6Strata | MoreInterlace |
| W6Finish | MorePacking, MoreRightData, MoreSample |
| W6Sheet | MoreSample, with new operands |
| W6BaseSheet | MorePacking for the packed grid computation |
| W6Operators | MoreFastDefs, MoreFastBridge, MoreMemoBridge, MoreMemoFactoredProof, MoreMemoLinearProof |
| W6CacheSupport | MoreMemoBase |
| W6FastSeries | MoreFold, MoreSeriesDefs, MoreSeriesBridge, MoreFastDefs, MoreFastBridge |
| W6Sparse | MoreEncode, NextWBase, NextWProof, NextWTransfer |
| W6Calc | MoreIntegerMoves for related integer-to-real correspondences |
| W6Paid | MoreSides for the scalar part of the endpoint calculation |
| W6Ledgers, W6Balance | MoreLedger with two additional currents and modified endpoints |
| W6Uncharged | MoreAxial for the engine fields and MoreExecution for part of the drift argument |

The transition from four to five retained sites changes the degree and width-growth bounds, the penalized rate, the insertion rule, and the range of the enumerations. The new two-current calculation and the denominator of the step law change additional operators and finite windows. The v5 numerical comparisons and receipts cannot certify these modified formulas.

## Origins of the new tables

* W6Data uses the masks, bias, numerical scales, step matrices, row matrices, shifts and current coefficients from 1184. The skew matrices are assembled from the upper-triangular coefficients. W6Layer reuses the v5 finite-check structure and tabulates new cone inputs from the new step data. W6Gauge uses the skew specifications and the submitted oriented arrays. These three source files were reproduced byte for byte from the pinned input and the v5 MoreLayer source.
* W6Rows0 through W6Rows10 and the W6Band modules, W6Inputs, W6CM modules, W6SharedB modules, W6Shift modules and W6Quick implement new checked caches. Their numerical arrays are derived from the new operators. The project’s integer algorithms proposed these values, and the Lean proof checks the required equalities.
* W6BareCore, W6BareRow0 through W6BareRow10, W6BareBody, W6BareInputs, W6BareMask1 through W6BareMask10, W6BareSlide0 through W6BareSlide8 and W6BarePacket reproduce the computational definitions of the W6 modules in a smaller Lean environment. The sources in the preceding table apply transitively. W6BareSheet reproduces computational definitions from the v6 alignment lemmas and X6Layout. W6Bits000 through W6Bits168 in steps of 12, W6BitsMap and W6BitsGoal hold the X6 sheet values and selector or use the resulting test. W6LiftTree, W6LiftBits and W6Canonical identify the smaller computation with the mathematical test.
* W6Spread, W6Masks, W6Columns, W6Balanced, W6Recode, the W6Grid, W6Row and W6Group proofs and the four supplementary checks W6MaskExample, W6RimExample, W6RimReal and W6Negative are part of the new Lean development. The supplementary modules are independent of the main bound.
* X6Layout, X6Lower000 through X6Lower171 and X6SheetIndex are the same source files in both upper work areas. The combined proof uses only one copy of each. Their values are the v6 comparison sheets and class selectors.

The attribution map records provenance. It does not confer a license or replace the separate build and verification report.
