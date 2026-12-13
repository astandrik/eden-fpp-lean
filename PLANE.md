# Realizing the row comparison on the square lattice

This note expands the planar realization lemma in Section 5.
The proof separates a finite geometric test on the exported graph, a
deterministic statement about coordinates and the clock comparison.

## Coordinates and physical arrows

Let X be the rightmost occupied column and fix one frame F=(X,a,ε), where
a is a residue modulo 13 and ε is 1 or −1. A vertex (x,y) has label

    π_F(x,y) = (X−x, a+εy mod 13).

The lag is an integer. The first coordinate is never reduced modulo 13.
Write A for all retained labels, including present optional positions,
and R for the set of vertices already reached in the plane. Support means
A ⊆ π_F(R). The initial five vertices at height y and columns 0 through
4 support the five labels (0,0), …, (4,0) in frame (4,−y,1).

Choose and retain one representative for each active label before the
next ring. Different labels require different vertices. At a representative
(x,y) of (i,j), interpret directions as follows.

| Direction | Physical neighbor | Target label in F |
| --- | --- | --- |
| East | (x+1,y) | (i−1,j) |
| West | (x−1,y) | (i+1,j) |
| Up in the frame | (x,y+ε) | (i,j+1) |
| Down in the frame | (x,y−ε) | (i,j−1) |

The residue in the last column is taken modulo 13. For example, with
a=0 and ε=1, going up from physical height 12 reaches height 13.
Another representative of residue 0 could be at height 0. No jump
between those heights is made. Arrows with the same target label may
have different physical endpoints. Only the winning arrow supplies
the new representative. Distinct source-direction pairs use distinct
directed bonds, even when they lead to the same stored state.

## Frame change and the local certificate

If the target before relabeling is t, an advance first produces lag −1
and then increases X by one. For F′=(X+δ,a′,ε′) write

    ρ(i,j) = (i+δ, a′ + ε′ ε (j−a) mod 13).

This map is injective and ρπ_F = π_F′. The same ρ must be used for
the entire successor B. The local condition is

    B ⊆ ρ(A ∪ {t}).

After the ring the reached set contains R and the winning physical
neighbor. Thus it supports B in the new frame. One can choose the
next representatives from the transformed surviving labels and the
winning endpoint. Relabeling changes coordinates only. Dropping a
site can never invalidate the support of the remaining labels.
This proves the induction over selected rings.

The C++ checker supplies the input to this argument. Its frame map goes
from the stored destination back to the shifted source coordinates,
the inverse convention for the residue map above. For an advance the
checker shifts old lags first and marks the new lag-zero site. An
old label shifted to lag five can be forgotten since no successor
requires it. At an ordinary transition the checker compares the
restored ordinary set and all three tag positions under one rotation
or reflection. For every active mask the known sites must supply the
ordinary representatives. The transported optional mask is also
checked. A fill leaves the frame fixed, adds a missing optional site
and uses the exact number of distinct supplying arrows.

The checks in [wide_scalar.cpp](extensions/wide/wide_scalar.cpp) use
unsigned 128-bit sets for the five layers of 13 labels. The highest
possible bit is 64. Inspect `Geometry::audit`, `Geometry::lift`,
`Geometry::tags` and `Geometry::filter`. The 13-row export has
247,562,138 transition slots, 1,980,497,104 slot-mask pairs and
1,954,016,084 pairs of positive multiplicity. There are 7,118,646 slots
with zero ordinary multiplicity. The recorded `forced_lifts=0` says
that no restored ordinary set needed the special inference from a
necessary hidden source. The program still checks optional sources.

## Clocks and motion of the endpoint

All decisions use the current state and past rings. Use the same
rate-one directed Poisson processes as for full discovery. At each
stopping time the chosen distinct directed bonds have fresh independent
waiting times. A site reached earlier by the full process is still
available to the policy. Induction therefore gives the comparison on
the plane. Taking a quotient of the physical graph would require a
different argument.

For each fixed number j of advances after startup, strict decrease of
the internal batch index and the finite number of fills bound the number
of physical moves. The vertical displacement is bounded. Restart at
the last reached site, independently reflecting the entire rule at
each block. Translation invariance and fresh increments give independent,
centered displacements. The expected cost of the vertical return after
k blocks is at most a constant depending on j times √k. Divide by k(j+4),
send k to infinity and then j to infinity as in Section 6.

## Exact scope of Lean

[Plane.lean](lean/Plane.lean) proves the step identities, nearest-neighbor
property, injectivity, the seed and the support implication. In
`EdenPlane.realization` the representatives are existentially quantified
before the universal quantifiers for the source, direction, next frame
and survivor set. [CheckPlane.lean](lean/CheckPlane.lean) checks two
explicit contracts and the axiom lists of twelve declarations.
The finite graph, its transition multiplicities, the choice of a
nonanticipating policy and the Poisson argument are separate inputs.
[The independent count](BURNSIDE.md) checks the number of admitted
ordinary words. Reachability and physical support are separate questions.
