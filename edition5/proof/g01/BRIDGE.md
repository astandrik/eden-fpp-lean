# G01 operators and the edition 5 integer tables

This offline check connects the five arrays of candidate 11505 to the local operators in the Lean proof. It evaluates the candidate's convolution and block formulas independently of the serialized Lean tables. Every comparison uses integers or exact fractions. Decimal strings in the output are for reading only.

The checker agrees with the stored transitions, joins, centered fluxes and skew corrections. It checks the full finite set of unit increments and edge values specified below, selected two-row contacts, and the complete coefficient differences at gaps 15 and 16. The check samples the composed contacts. It does not prove an FPP bound. The mathematical proof and the Lean replay are separate checks. The operator identities below explain how the finite comparisons extend to other levels.

## Reproduction

Use Python 3.12 and its standard library. Run from the directory containing this note. Set `EDEN_SRC` to the distributed `src` directory with 485 Lean files and `CANDIDATE_11505` to the original `run.py` from candidate 11505. The 585-file reconstructed build tree has a different inventory. No archive extraction, compiler, network access or package installation occurs in this script.

```sh
python3.12 -IB bridge.py --src "$EDEN_SRC" --input "$CANDIDATE_11505" | cmp - bridge-result.json
```

The program checks the input digests before reading the numerical literals. It parses the candidate as syntax, takes the unique top-level assignment to `WITNESS` and uses `ast.literal_eval` on its right-hand side. It never imports or executes the candidate. The Lean reader recognizes the fixed integer lists in `G01Data.lean`, `JoinData01.lean`, `FluxData01.lean` and `SkewData01.lean`. The lookups and score operations are explicit Python translations of the corresponding definitions. It does not elaborate Lean.

| Pinned input | SHA-256 |
|---|---|
| Candidate 11505 file | `d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2` |
| UTF-8 source span of the WITNESS literal | `70cfbaa64a2020e7bb80053e48e3a1e1446462098b838378b36ac7ad88cc714f` |
| Inventory of the 485 distributed Lean sources | `8e49161a9c5bcad810b101959a9a08f70c92b561f7eb8ce4aacba2d01f448cd3` |

For the inventory, sort relative POSIX paths ending in `.lean` lexicographically. Concatenate one line per file, consisting of the lowercase SHA-256 in hexadecimal, two spaces, the relative path and LF. Hash the UTF-8 encoding of the result. Individual hashes for the tables and relevant definitions are in `bridge-result.json`.

## Coordinates and transitions

Set \(D=10^{26}\). The arrays below are divided by D in the mathematical formulas. Coordinate \(3t+j\) means level \(t\in\mathbb Z\), channel \(j=0,1,2\). The blank \(e\) has value \((1,0,0)\) at every level. A raw atom \(a_x^s(t)\) has scalar entry \(1_{t\ge x}\) and two auxiliary entries \(s 1_{t=x}\). In `Machine40.lean` the tag order is \(-e_1,+e_1,-e_2,+e_2\) in the auxiliary plane. A nonblank message is a finite convex mixture of raw atoms.

The array P represents \((Pf)(t)=\sum_{j=-9}^9 P_j f(t+j)\), with array index \(j+9\). Both extreme taps vanish outside the scalar entry. The checker verifies \(P_{-j}=P_j^T\), \(Pe=e\), and zero mean displacement of the scalar jump distribution for every tag. Consequently \(P a_x^s\) is zero below \(x-9\), equals e from \(x+9\) onward, and has no auxiliary entry at its first possible nonzero level.

The cutoff \(K_i\) vanishes below \(i-2\), applies the symmetric 18 by 18 block K on levels \(i-2,\ldots,i+3\) and copies only channel zero above the block. Write \(G_i=K_iP\). At each level of the integer output \(D^2 G_i a\), let \(m\) be the jump of the scalar coordinate, \(p,q\) the two auxiliary values and \(r=m-|p|-|q|\). The checker verifies \(r\ge0\). The numerators for the four tags, over the common denominator \(2D^2\), are

\[
   r+2(-p)_+,\quad r+2p_+,\quad 2(-q)_+,\quad 2q_+.
\]

This splitting assigns the unused mass equally to the two signs of the first auxiliary axis. It reproduces the message at every level. The program compares the ordered lists after omission of zero entries, including all 3,025 stored weights. The blank row has 17 entries, the 96 central rows have 2,856, and the four free rows have 152.

Translation reduces the test to \(i=0\). A threshold \(x\le-12\) gives the blank row. For \(-11\le x\le12\) the stored index is \(4(x+11)+s\), with s now the integer tag. A threshold \(x\ge13\) vanishes across the whole block and gives its translated free row. These cases account for the blank and four signs at every threshold from −12 to 13, a total of 105 comparisons covering 101 stored templates. Their offsets in the Lean convention range from −9 to 21. Aligning outputs at \(\max(i,x)\), with a blank aligned at i, gives exactly 88 distinct lists with offsets from −14 to 9. See `G01Data.lean` 3246–3291 and `Views01.lean`.

## Joining and the current

For at least one nonblank argument put

\[
 I(a,b)=\sum_t\big(1_{t\ge0}-\langle (Pa)(t),b(t)\rangle\big),\qquad
 J(a,b)=\langle Pa,Ub\rangle,
 \qquad
 (Uf)(t)=\sum_{k=1}^{50}c_k(f(t+k)-f(t-k)).
\]

Brackets between full signals sum the dot product over all levels. In I the summand vanishes at both tails. In J the second factor has finite support. The speed \(v=\sum k c_k\) has numerator 249838716420216616426559656 over D.

* **Join.** For atoms at x and y, subtract the step at \(\max(x,y)\) first. Its contribution to I relative to the step at zero is \(\max(x,y)\). The correction vanishes for \(|y-x|\ge9\) by the extreme-tap and centering checks. With a blank on one side I equals the other threshold. The checker compares all 272 stored entries for 17 gaps, both seam gaps ±9 and both blank placements. The two-blank sum would diverge. `join01 none none` is the separate convention zero.
* **Current.** For a second atom at y, \(Ub\) vanishes outside \([y-50,y+50]\). At the topmost level its scalar entry vanishes. For \(y-x\ge59\), \(Pa=e\) on that support and the scalar step difference sums to \(2k\) for each k. Thus \(J=2v\). For \(x-y\ge59\) the only possible intersection is the bottom level of \(Pa\), with scalar entry only, and the top level of \(Ub\), with scalar entry zero. Thus \(J=0\). The checker compares all 944 stored entries for gaps 0 through 58, the opposite ordering and both boundaries ±59. `fluxInt01` is \(D^2(J-v)\) on these pairs. The one-blank values are \(J(e,b)=2v\) and \(J(a,e)=0\) for nonblank b and a respectively.
* **The two-blank exception.** The operator gives \(J(e,e)=0\) because \(Ue=0\). Lean sets `fluxInt01 none none = 0`, so `current01 none none = v`. These values differ. Every cut of a nonempty row list has at least one nonempty side. Every transition outputs a probability distribution on nonblank atoms. The two cuts in `Abstract40.lean` 265–275 each explicitly retain the current row on one side, and the start and stop formulas at 241–247 also require a row. The drift proof at 330–339 assumes a nonempty list. Even if both exterior inputs to an edge are blank, each current or join in that edge has a transitioned argument. No two-blank current is used in that calculation. The two-blank exterior contact itself is meaningful.

These claims compare the stored translation-invariant tables in `JoinData01.lean` 148–160, `FluxData01.lean` 1134–1145 and `Current01.lean` 16–26 to their operator formulas. The exception is explicitly checked.

## Skew terms, increments and edges

A triple \((p,q,z)\) in Y or Z adds \(z/D\) at position \((p,q)\) and its negative at \((q,p)\). Translate both indices by \(3i\). The skew correction is

\[
 S_i(a,b)=4\big(\langle Pa,Y_i Pb\rangle+\langle a,Z_i b\rangle\big).
\]

It equals `correction01` divided by \(D^3\). All stored skew coordinates are between −9 and 12, corresponding to levels −3 through 4. Thus at a threshold \(x\le i-12\) the relevant reads agree with the blank, and at \(x\ge i+14\) they are zero. `SkewData01.lean` 5364–5377 stores an upper triangle over the blank and the 100 slots for thresholds −11 through 13. All 5,050 entries are checked. The actual comparison uses 109 choices per side including both boundary levels and all four tags, giving 11,881 ordered tests.

Write \(H_i=K_i-K_{i+1}\). The difference of the two joins with a transitioned argument is

\[
 I(a,G_k b)-I(a,G_i b)=\langle Pa,(K_i-K_k)Pb\rangle .
\]

Here a join with a mixture means its mass-weighted average. The reference steps cancel since each row has unit mass. The unit increment matrix \(P H_0 P\) has support on levels −11 through 13 in each coordinate. Arbitrary larger jumps telescope as sums of translated unit increments.

Since P commutes with U and P and K are self-adjoint,

\[
 J(a,G_i b)-J(G_i a,b)=\langle Pa,[U,K_i]Pb\rangle.
\]

In moving P and K across the second pairing, \(Ub\) has finite support. The first pairing also has a finitely supported shifted difference. Using antisymmetry of the centered current on all required pairs gives precisely the sum of the two centered flux contractions subtracted in `edge01`. Thus the direct edge matrix is

\[
 A_i=P(2H_i+4Y_i-[U,K_i])P+4Z_i,\qquad [U,K_i]=UK_i-K_iU .
\]

The checker expands both products of the commutator directly. The two products coincide outside levels \([i-52,i+53]\) because all taps then see the same zero or scalar-projection block. The commutator is symmetric, so this interval also bounds its columns. Convolving on both sides adds at most nine levels per side. The computed support of \(A_0\) spans −61 through 62 on both axes, with 54,565 nonzero coefficients. At level −61 only the scalar channel can contribute. A threshold at or below −61 therefore acts as the blank. At or above 63 the contribution vanishes.

For each side the test takes the blank and all four tags at levels −61 through 63, including both seams. The 501 by 501 ordered pairs give **251,001 unit increment comparisons and 251,001 edge comparisons**. The matrix calculation uses scalar suffix sums and auxiliary entries. The table calculation contracts the two integer transition rows with the join and flux tables as in `Inc01.lean` 9–13 and `Integer01.lean` 11–50. All 501 exposed-end signs are nonpositive. The corresponding exact tail statements for the Lean functions are in `EdgeTails01.lean`. Translation removes the choice of height zero.

| Quantity | Operator integer unit | Lean integer unit |
|---|---:|---:|
| Transition output and atom masses | \(D^2\) for signal values | \(2D^2\) for atom weights |
| Join | \(D\) | \(D\) |
| Current | \(D^2\) | \(D^2\) after adding the offset |
| Skew correction | \(D^3\) | \(D^3\) |
| Unit increment | \(D^3\) | \(2D^3\) |
| Edge | \(D^4\) | \(2D^4\) |
| Raw contact | \(D^6\) | \(4D^6\) |
| Contact with one additional transition on each side | \(D^{10}\) | \(16D^{10}\) |

Each unit multiplies the underlying real value. For the last row a blank side is scaled to the same unit as a transitioned one.

## Contacts, exterior restrictions and gap stability

Put \(V_{ij}=\sum_{i<k\le j}(K_i-K_k)\), with the empty sum zero. The two orientations are

\[
 B_{ij}(a,b)=\langle a,(A_i+4PV_{ij}P)K_jPb\rangle,
 \qquad C_{ij}(a,b)=B_{ij}(a,b)+B_{ji}(b,a).
\]

In the direct calculation the checker inserts the actual signal \(K_jPb\), then separately sums each permitted jump. In the table calculation it averages over the integer row for \(G_j b\) and adds the increment for every k. These are the formulas in `Machine40.lean` 38–60 and `Integer01.lean` 14–50. Linearity in each exterior extends the component comparisons to the two orientations and their sum. The code compares both orientations separately for 90 raw pairs, including every gap from 0 to 17, a gap of 31, a nonzero translated pair and tail cases. It also checks six pairs in the permitted exterior domain, including one-sided blanks and mixtures on both sides. The exact list is in `check_contacts`.

The local comparison in `Machine40.lean` uses `View`. Each exterior is either the blank or a transition \(G_\ell a\), with a raw atom or the blank as input. The domain restriction matters. At height zero put \(a=a_0^{-e_2}\). Then

\[
 C_{0,0}(a,a)=0.00162316069041878602659\ldots,
 \qquad C_{0,0}(G_0a,G_0a)=-0.00042653876392566816846\ldots .
\]

The positive example rules out imposing the small contact allowance on every raw pair. The six tested view pairs satisfy the Lean allowance \(1/1000799917193443\). The exhaustive check of that inequality on the required domain belongs to the Lean certificate.

For the raw contact, the first threshold at or below \(i-61\) acts as the blank, and similarly on the second side at \(j-61\). At or above \(\max(i,j)+72\) the result is zero on either side. Indeed a free transition shifts by at most nine, leaving at least 63 levels of separation on the opposite face. See `PairTails01.lean` 52–116. If an atom test has constant tails outside \([L,U]\), the Lean templates supported on \([-9,21]\) allow their shift to be clamped to \([L-22,U+10]\). These are the representatives used by `PairViews01.lean` 12–49. The anchor of the 88 aligned shapes uses a different translation convention.

### A coefficient test for the threshold 16

Write \(T_d\) for the matrix of \(C_{-d,0}\) and \(A_i^\circ=P(2H_i+4Y_i)P+4Z_i\). For \(i=-d\) the two oriented commutators combine by the product rule, using \(PU=UP\). Thus

\[
 T_d=A_i^\circ K_0P+PK_i(A_0^\circ)^T+
       4PV_{i0}PK_0P-P[U,K_iPK_0]P .
\]

For \(d\ge15\) take \(\Delta=K_i-K_{i-1}\). Its levels are in \([i-3,i+3]\). Since \(PK_0\) vanishes below −11, \(\Delta PK_0=0\). The program checks this product as a finite matrix at d = 15 and 16. In the difference of successive contact matrices the combined commutator cancels, and the vertical term also cancels because \(V_{i0}-V_{i-1,0}=(d+1)\Delta\). What remains is

\[
 T_d-T_{d+1}=(A_i^\circ-A_{i-1}^\circ)K_0P
                 +(A_0^\circ\Delta P)^T.
\]

The full support of \(A_0^\circ\) spans −12 through 13 on both axes. For \(i\le-16\) the first term has no overlap with \(K_0\) and the second has no overlap with \(\Delta\). The Python calculation of the entire coefficient difference finds 3,640 nonzero coefficients at d = 15 and zero at d = 16. The separate Lean stabilization result is `EdenForty.contact01_gap` in `Gap01.lean` 130–133. The comparison on two blank exteriors gives

\[
 C_{-15,0}(e,e)-C_{-16,0}(e,e)
       =3.01143962923023720494303\ldots\times10^{-11}>0,
 \qquad C_{-16,0}(e,e)=C_{-17,0}(e,e).
\]

This proves that gap 15 would be too early for exact stabilization. The JSON gives the exact fractions, including the difference.

## Negative controls and limits

Fourteen deliberate changes are tested after input hashing. These include a symmetric auxiliary tap, a diagonal block entry, a shift change preserving the velocity, both skew arrays, a mass-preserving transition error, individual table entries, the exceptional two-blank convention, missing vertical moves, premature gap saturation, the raw-pair domain and the factor of two in the edge unit. A changed case passing its comparison aborts the check.

The finite operator products and the selected numerical evaluations are independent Python calculations. The derivations for all integer thresholds use finite support, translation and linearity. They are explanatory mathematics here. This script does not check every two-row sign, validate unrelated parts of the input program, compile any Lean file or replace a proof replay.
