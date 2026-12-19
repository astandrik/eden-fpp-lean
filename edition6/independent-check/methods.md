# A reduced integer sign certificate for the 11-mask upper bound

Start with s-d-h's upper data, without the three extra arrays \(M_0,M_L,M_R\).
This leaves the shifts and both rim commutators intact.
The omitted terms telescope to zero, but the local signs must be established
again. Let \(C_{d,u,v}(i,j)\) denote the resulting integer contact in units
\(10^{139}\), with \(n_d=159+3d\) rows and \(159\) columns. The exterior
law weights are expressed in units \(M=6\cdot10^{57}\).
No positivity requirement is imposed on the raw entries of C.

## Shared matrices

Fix a set of triples \((d,u,v)\), and let \(e\) be the largest d in the set.
Use a signed matrix D with \(n_e\) rows, of size at most \(2^{62}\)
entrywise, and an integer \(\lambda=10^{139}/2^{61}\).
Set \(m=3(e-d)\). The pointwise inequalities to check are
\[
  \lambda D_{k,j}\le C_{d,u,v}((k-m)_+,j).
\]
Equivalently, compare the first entry of each C column to the maximum of
the first \(m+1\) D entries, and the remaining entries to the shifted D
column. Checking only the entry at index m is in general insufficient.
There are ten actual triples for which a preceding value is larger.

For a left exterior signal of height h, use the same one of the 828
laws at height \(h+(e-d)\). The left extension has exactly the clipped
indices \((k-m)_+\) after transfer. A weight discarded at the high end
is still discarded because \(n_e-m=n_d\). The blank is the first law at
shift zero, and the extra high codes use the last three catalogue laws.
Thus it suffices to check the projected signs of D. The selection file
data/sheets.json contains [d,u,v,class,e]. A class with index 171 is
the zero matrix, which accounts for 455 directly nonnegative blocks.
The other 2,031 blocks share only 171 smaller tests.

## Projection by integer convolution

For a signed vector f with \(|f_i|\le 2^{62}\), an exterior law \(\rho_t\)
and an integer shift s, use a padded vector \(g\) obtained by repeating
the initial value 75 times at the left and extending by zero at the right.
Write \(a^\pm=\max(\pm a,0)\). Compute
\[
 V_f(t,s) = \sum_{k=0}^{77}
 \left\lfloor \frac{\rho_t(k)}{2^{143}}\right\rfloor g^+_{3s+k}
 -\left\lceil \frac{\rho_t(k)}{2^{143}}\right\rceil g^-_{3s+k}.
\]
Multiplying by \(2^{143}\) gives a lower bound for the exact projection.
To evaluate all \(828(78+e)\) cases use base \(R=2^{160}\). For each of
the three residues c modulo 3, encode the padded vector as a polynomial
with coefficients \(g_{3i+c}\) and use the reversed polynomial with
coefficients \(\rho_t(3k+c)\) at positions \(148t+25-k\).
There are 123 padded positions per residue. Since \(123+26-1=148\),
products from different input profiles do not overlap. The requested
coefficient is at \(148t+25+s\). All coefficients, including padding,
have magnitude at most \(2^{120}\) before further deductions.
The proof uses all coefficients and checks signs at the useful shifts.

## Sparse nonnegative combinations

For fixed left law and shift, the column-wise lower estimate is the vector
\(V(j)=V_{D_j}(t,s)\). A signed vector \(\beta\) is eligible if every
right projection of it is nonnegative. For each shared matrix provide
at most 80 eligible vectors with entries \(|\beta_j|\le2^{53}\). The
pointwise target for every j is
\[
 V(j)\ \ge\ \sum_b z_b(t,s)\beta_{b,j},\qquad
 0\le z_b(t,s)<2^{92}.
\]
Together with nonnegative right weights and the lower estimates just
proved, this suffices for the original bilinear sign.
After subtracting the right side each coefficient has magnitude less
than \(2^{159}\), so the same 160-bit sign test applies.

The search uses a coordinate p with \(V(p)<0\) when one exists. Take
\(z=\lceil -V(p)/2^{30}\rceil\) and take a coordinatewise lower integer
envelope of the normalized \(V/z\) over a group of inputs. Split the group
if the resulting vector fails an eligibility test. One may zero
unnecessary positive entries after testing the new vector. The final
check needs only the displayed inequalities, and a separate test of
eligibility. Even a malformed group selection or an arbitrary price
proposal gives a sound implication when those checks pass. The Lean
implementation masks the price coefficients to 92 bits before their use.

The numerical passes for both the original and zero-bond versions are
described separately in NUMERICAL.md and JOURNAL.md. These notes document
the mathematical method, with actual proof status recorded by module
and input identity.
