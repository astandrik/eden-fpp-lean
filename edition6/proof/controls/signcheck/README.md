# Independent audit of the lower comparison windows

This optional audit reads the numerical Lean sources and recomputes each projected sign by ordinary signed dot products. It uses the 1024-unit allowance, the 61-bit offset for the contact coefficients and the 63-bit offset for the auxiliary price vectors. It needs no planner output, original search data, Lean build products, network or Python packages.

The audit covers 144 central configurations and 147 rectangles. It checks the submitted numerical data. The mathematical reduction to these rectangles, the derivation of the contact matrix from the process and the implication for the time constant remain parts of the Lean proof.

## Running the audit

Use Python 3 on a little-endian machine and a C++17 compiler supporting signed 128-bit integers. The reference run used Python 3.12 and Apple Clang 17. The C++ process is single-threaded. Compilation takes place in a fresh temporary directory.

Run this command from the directory containing the `signcheck` folder. Replace `path/to/src` with the flat directory of Lean source files.

~~~sh
python3 -IB -S signcheck/check.py path/to/src \
  --controls --include-inactive --verbose \
  --expected-sources 241143880e253d7d72e39ebec4fd761273f987f64a707db8b1f1f85213cbf1e4 \
  --output report.json
~~~

The summary is printed as JSON. A zero exit code requires nonnegative margins on every active test. The detailed report also records the sources actually consumed, their hashes, and the extremizing indices for every rectangle. An existing output file is compared byte for byte and never overwritten. The reference full report in this folder has SHA-256 `e79181527dafe17c55419086dbc5cc19f1ae9b8adb183c68a0883328a2e86208`.

* Use `--sample` for just four rectangles at three centres. Omit the full source digest in this mode.
* Use `--sanitize` for a second run with the compiler’s undefined-behavior checks enabled. This does not change the report.
* Use `--cxx clang++` or `--cxx g++` to choose another compatible compiler.
* The default checks all active entries. `--include-inactive` additionally evaluates positions excluded by the actual masks. Their signs are diagnostic and have no role in the inequalities.
* `--controls` requires the checker to catch five intentional in-memory errors. They inflate a contact row, a left price vector and a selected payment, enable a forbidden position and select a ray outside the mask.

The optional source digest is the SHA-256 hash of the concatenation of one UTF-8 line per consumed module, sorted by module name. Each line contains the lowercase SHA-256 of the original file bytes, two spaces, the filename including the Lean extension and a line feed. It identifies the 761 source files used by this calculation. It does not identify the entire article or the full transitive closure of the Lean proof.

## What is checked

[lean_inputs.py](lean_inputs.py) extracts the exact physical row weights from `TrData`, constructs the 312 integer stencils and checks the original input gains, the payment table and the level factors. It decodes the contact fields from the two 3072-bit limbs per 69-entry channel. It also reconstructs the two masks from the height and mark definitions, separately enumerates the geometrically admissible inputs and checks the resulting closed-form counts.

[receipt.py](receipt.py) expands every branch and shift in the selection trees. It verifies nonoverlapping label assignments, zero padding, bounds, coverage of the finite list of rays, the two orientations and partition of the complete column interval. All selectors are read from the Lean declarations. A missing label at an active position contributes an actual zero vector. It is not skipped.

[signs.cpp](signs.cpp) computes the inequalities without using the packed multiplication of the formal verifier. For each stencil the low plateau repeats the first value and the upper tail vanishes beginning at height 40. Each distinct left price vector is checked once per active left position, even if the same vector is used by several pieces of the tree. At every active right position, both payment bounds and all the raw-column bounds are checked.

Write $K=2^{60}$, $C_{ij}$ for the rounded contact integers and $h_{\ell i},a_\ell,b_\ell$ for the price vector and two payments at label $\ell$. At label zero all three are zero. Let $U,V$ denote the integer insertion distributions, $H_L,H_R$ the height factors and $P_L,P_R$ the integer bills. The bills are computed by dividing the corresponding nonnegative numerator by $2^{71}$ and taking its floor. The checked margins are
$$
\begin{aligned}
a_\ell H_L+b_\ell P_L-\sum_i U_i h_{\ell i},\\
K(1024+h_{\ell i})-\sum_j V_j C_{ij},\\
P_R-a_\ell,\qquad H_R-b_\ell .
\end{aligned}
$$

All signed additions and products in these expressions use widened integers. Each insertion has nonnegative integer mass at most $2^{60}$. Its dot product with any signed 64-bit row therefore has magnitude at most $2^{123}$. The remaining bounds on payments, heights and contact values keep the margins strictly within $2^{125}$. [check.py](check.py) recomputes every reported minimum at its extremizing entry using Python integers and the original unmerged tap coordinates.

## Reference counts

| Quantity | Count |
| --- | ---: |
| Distinct auxiliary price vectors by rectangle and row | 11,741 |
| Pieces in the selection trees | 31,797 |
| Left sign checks | 288,324,692 |
| Right sign checks | 704,694,160 |
| Right sign checks with no selected ray | 228,977,144 |
| Payment checks | 4,602,792 |
| All active sign checks | 997,621,644 |
| Active violations | 0 |
| Optional inactive checks | 927,060,180 |
| Negative left margins outside the mask | 55,746 |
| Negative right margins outside the mask | 227,379,567 |

The least active right margin is 10 in the displayed integer scale. There are 745,587 active right positions with no ray. None of the 2,651,916 inactive right positions carries a ray. In the JSON report, suffixes 0, 1 and 2 denote inactive positions, canonical admissible positions and the extra tested positions at offset 13, respectively. Negative values outside the masks show why those restrictions must be retained.

For a central row with height $h$ and mark $m$, the unforced canonical count is $224(92-h)+80(39-m)$. A compulsory donor gives $10928-224h$ canonical inputs and additionally $316-8h$ tested inputs in the mask. Exactly three centres have two alternative donor rectangles, each with an overlap of $10928^2$ pairs. The canonical count with these repetitions is 55,829,439,744. Removing 358,263,552 repeated pairs leaves **55,471,176,192 distinct canonical pairs**. The masks test 56,254,708,704 distinct pairs including an additional 783,532,512 pairs. These are coverage counts. The separated calculation does not explicitly enumerate the full Cartesian products.
