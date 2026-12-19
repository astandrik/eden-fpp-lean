# Independent integer verification of the upper data in PR 1184

This is an internal check for the original s-d-h numerical witness at
commit 44683b45e54f364924a109173fddf13a7e4244c9 of
[the contributing fork](https://github.com/s-d-h/left-to-solve-biology/tree/44683b45e54f364924a109173fddf13a7e4244c9/evidence/eden-fpp-time-constant-z2/s-d-h-3).
It establishes the finite signs on the specified catalogue using directed
integer comparisons. The connection of that catalogue with physical growth
is a separate mathematical step. This check does not itself claim Lean
verification, an independent outside review or a run under the single
container time limit.

## Inputs

The script src/read_witness.py treats the submitted file as bytes. It
checks the pinned Git file identities and SHA-256, reads one encoded
payload with a size limit, and rejects duplicate JSON keys. It never
executes the submitted code. The key numerical inputs are integers. The
rounded floating-point field in the source metadata is not used.

The integer scales in src/kernel.py are \(A=10^{12}\) for the three marks,
\(D=10^{16}\) for the walk and \(B=S=10^{17}\) for the operators.
A catalogue law has total mass \(M=6BA^2D\). The raw matrix C and the
two exterior charges are in units \(U=SB^2A^2D^4\).
Combining the shift sums in integer units gives
\(244505984935477178+401850941603=244506386786418781\).
Thus the endpoint of the comparison, subject to the geometry and the
physical drift argument, is \(10^{17}/244506386786418781\).

## Derivation of C

Write \(E=P A_x\), \(G=K_u E\) and \(H=P G\), retaining all scale factors
inside each operator. The half-line scalar projection is included in K.
The finite correction W is K minus that projection multiplied by B.
The operator Q sums horizontal and transverse arrivals at multiplicities
2 and 4, the auxiliary skew term, the shifted W and half-line
commutators, and the commutator \(KPU-UPK\) of the four shifted scalar
operators (the letter U here denotes each shift difference).
The last matrix is constructed by adding \(KPU\) to its transpose.
For the half-line part the surviving entries straddle the origin and
the sum of the two radii is at most 11. For the W part only the finite
matrix is needed. The independent site walk and endpoint checks include
walk symmetry, 45 monotonicity tests, the 27,225 cone signs and the exact
normalization of all 828 laws. In particular the 26 height entries
are each split between labels by closed linear expressions, rather than
recursive division.

Let Z be the raw skew matrix, V the additional skew convolution on
auxiliary channels and \(R = WV D^2\). In the first orientation the
contribution, with the right coordinates translated to the left frame, is

\[
 (E_L^\top Q + A_L^\top R^\top) H_R +
 (4BD^3 A_L^\top Z + E_L^\top R) G_R.
\]

Indeed \(R^\top=-VW D^2\). Add the reflected expression and the
direct two-sided jump term
\((BD)^2 J_L^\top(M_J+M_J^{\prime\top})J_R/4\) at gaps up to 2.
The half-line arrival difference is also formed directly in integers.
The adjustment at each of the unattained masks is accounted for by
retaining only the last three trailing bits if the full four-bit
configuration is not in the 11 masks. The site rule for mask 0 permits
the leader and four trailing sites. This distinction matters for the
interpretation of the description “up to 4 sites” in the PR.

In src/columns.py the x inputs are encoded as a signed polynomial evaluated
at \(2^{512}\), with one digit per input. The two orientations are evaluated
together by moving every y-side operation to the x side by adjunction.
The final contraction against a marked input is a scalar suffix sum plus
two auxiliary values. The auxiliary register 'size' tracks a coordinate
bound independently of the large integer, starting at the maximum absolute
input, multiplying by absolute coefficients and adding under both addition
and subtraction. Before adding the center offsets or extracting lanes it
is required to be strictly smaller than \(2^{511}\). Thus all centered
digits are in \([0,2^{512})\) and there is no carry or borrow, including
at block boundaries. Each block is also checked at six coordinates by
unpacked contraction of the two oriented expressions.

## Covers and rounding

For a gap d the two vector lengths are \(n_x=159+3d,\ n_y=159\).
For a given exterior height h, send the 78 catalogue entries k to
\(3(h+18)+k\), with negative indices collapsed into slot 0 and indices
at or above the length discarded. A discarded coefficient never changes
the denominator M. The left heights run from −43 through \(34+d\),
the right heights from −43 through 34. Each height has all 828 laws.
The 13 additional window codes duplicate members of this enumeration.
The blank equals the first law at height −43, since its mass lies below the
clipping threshold. The 12 high inputs are the final three catalogue rows
at heights −1 to 2. Their exterior jump vanishes, as checked independently
from the walk. A blank channel in the middle of a contact is different.
The vector \(P\,\mathrm{blank}\) has auxiliary components
\(1846461647540456/10^{16}\) and \(-489644990172427/10^{16}\).
The opposite charge at a gap-20 virtual boundary remains in the check.

Divide the physical integer vector entries by M and write l and r for
these nonnegative vectors, each of total mass at most one. Divide C, T₂
and T₃ by U. The expression tested is exactly

\[
 l^\top C r + T_2^\top r + l^\top T_3.
\]

The charge T₂ is nonzero only for a near left height \(-2\le h\le2\),
and T₃ only for a near right height. The related jumps, normalized by
\(4SAD\) (after incorporating the signed gauge) and \(BAD^2\), respectively,
have nine coordinates. Their products are integral dot products. In
src/price.cpp take lower dyadic endpoints of the first vector at \(2^{78}\)
and of the second at \(2^{61}\). The corresponding upper increments are
0 or 1 in those units. If the operands in integer units have lower
endpoints p and q and upper increments a and b, multiplication is bounded
below by

\[
 p q + \min(p,0)b + \min(q,0)a .
\]

This follows by expanding both increments and dropping their nonnegative
product. The dot sum is shifted down by 78 bits with signed floor, so the
final scale is \(2^{61}\). The charges are also checked on 50 entries per
block by direct, full-precision integers. Raw C entries are bounded below
by flooring at \(2^{61}\) and capping above at \(2^{61}\). Signed sums
always use lower weight endpoints on nonnegative coefficients and upper
endpoints on negative coefficients.

The tree in src/forest.cpp partitions the contiguous catalogue interval
[0,828) into two integer halves at each internal node. Its weight bounds
at scale \(2^{58}\) and entrywise minima of correction vectors include
all descendants. For a fixed right height and node R first obtain lower
bounds \(v_i\) on the entries of \(C r+T_3\).
In taking the minimum dot product, clipping the lower estimate of \(C r\)
to −1 from below is valid since \(C_{ij}\ge-1\) and \(\sum r_j\le1\).
For a left node L, a lower bound is then the separate sum of the lower
dot product against v with the weight box of L, and the lower dot product
of the minimum left correction with the weight box of R. This remains
valid without independence between a weight and its own correction.

Far left heights have zero own correction. For those, if v is nonnegative
on the entire support at a height, the test is complete. Otherwise the
tree test applies. For a far right height, the T₃ correction vanishes.
One may drop all near left candidates when every right coordinate in the
support has a nonnegative lower bound for \(l^\top C+T_2^\top\) for all
4,140 near left laws. The separate price pass computes this bound row by
row at weight scale \(2^{61}\). When these tests are inconclusive the
algorithm subdivides the left node first, and then the right node. At a
singleton on the right no depth restriction remains on the left. Every
unresolved pair goes to exact integer evaluation. Reaching the buffer
limit or missing a blank would be a failure. Neither occurred.

For the charge dot products the first and second rounded components have
magnitude below \(2^{58}\) and \(2^{61}\). The absolute sum of nine products
including the two one-unit cross terms is below \(2^{124}\).
For the one-sided direct pass, the individual upper weights sum to at most
\(2^{61}+78\), so the maximum accumulator is below \(2^{123}\).
For a tree box each of its 78 upper weights is at most \(2^{58}\).
The intermediate \(v_i\) are bounded by \(2^{62}\), the corrections by
\(2^{61}/1000\). The two sums together are bounded in magnitude by
\(78\cdot2^{58}(2^{62}+2^{61}/1000)<2^{127}\).
All native integer upper limits are checked or implied by these bounds.
C++20 is required for arithmetic signed shifts.

## Observed results and controls

* 66 unordered mask pairs at zero displacement, plus 20 times 121 ordered
  pairs for positive displacements. All 2,486 blocks passed.
* 74,969,136 raw matrix entries, including 768,837 negative entries.
  A test of the contact before projection onto real profiles would fail.
* 11,732,599,498,334 indexed window pairs including duplicates. There were
  3,744,284 right tree nodes and 189,656,607 left node visits. The right
  tree count equals twice the number of accepted leaves minus 78 per block.
  Left visits include retries under a new right subdivision. The code
  separately enforces the total coverage of right catalogue indices.
* No unresolved pair left by directed integer intervals. Changing the first
  shift by \(5\cdot10^{11}\) fails the test. The exact value at gap zero,
  masks (8,8), NN (1668,1266) changes from approximately \(+1.37051\cdot10^{-6}\)
  to \(-2.87096\cdot10^{-6}\), consistent with the independent diagnostic
  in [board note 14859](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=14858).
* The local two-worker sweep took 618.731 seconds before combination.
  Peak simultaneous RSS over the sampled processes was 565,984 KiB.
  These are observations of a local audit using two processes.

The local diagnostic receipts were data/full/summary.json, data/full/inputs.json
and the 2,486 keyed JSON records. The combined digest is
00af0f29dc30921880e0973e2ae12e29bd2e7bcee64b672b5bb7a0ef1ef37418.
The pinned-buffer build uses separate hashes. Each keyed record binds its input snapshot and compiled binary identities.
A rebuild on another toolchain can change the binary identities. Compare
each block's raw and directed data hashes and counters separately in that case.
