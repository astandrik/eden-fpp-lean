# A local certificate for crossing the five-column strip

## Finite graphs and arrival times

Fix n = 1,000,000 and m = 499,998. There are four horizontal steps from
column m to n−m. For an integer H ≥ 1 define R = H + 20 + 4(m+1)(13,448,351+1).
Both side graphs have heights from −R to R. Their columns are 0 through m
and n−m through n. Remove every vertical edge on the inner boundary of
each side. Use the entire induced strip on columns m through n−m and
heights −H−1 through H+1. The graphs share boundary vertices but have
pairwise disjoint edge sets. In particular there are no vertical side
edges beyond the part of the inner boundary covered by the strip.

All distances in this construction are taken on these finite graphs.
Let Lᵢ and Rⱼ be distances from the left and right sources to the respective
inner boundaries at heights i and j, and Cᵢⱼ the distance across the strip.
For |i|, |j| ≤ H, concatenation in the original undirected graph gives

    Tₙ ≤ Lᵢ + Cᵢⱼ + Rⱼ.

Removing loops can only reduce the cost. The finite distances may exceed
their infinite-graph counterparts.

### Joint discovery law

Fix a finite connected graph and one source. In static first-passage
percolation, expose a bond only when one endpoint is first reached. At a
discovery time, condition on the past discoveries and their times. New
boundary bonds have unused independent Exp(1) durations. For bonds still
active, survival to that time leaves independent Exp(1) residuals by
memorylessness. This argument iterates after each exponential race.
Only discovery information is needed here, without conditioning on the
future values of exposed clocks.

For discovered set A and v outside A, the jump rate to A ∪ {v} is the
number of bonds from A to v. The process using independent rate-one
Poisson rings on the two directions of each bond has exactly these
rates, since only the direction out of A can cause a discovery. The
generators and initial states agree. On a finite state space this
determines the law of the whole process. All first discovery times are
measurable functions of that process, so their joint laws agree as well.

On each side use the same directed rings for the full and restricted
processes. Every site retained by the policy has already been reached
by the full process when retained. This follows by induction on the
selected rings, including the case of a site reached earlier and then
forgotten. A row reindexing changes labels only. The physical representative
does not move. Distinct ordered source and direction pairs have distinct
Poisson processes. At a policy stopping time their subsequent increments
are fresh by the strong Markov property.

After completion of one horizontal row in the 5 by 3 startup rectangle,
all lags lie between 0 and 4 and the leading column starts at 4. Until the
next advance, internal ordinary moves strictly decrease the checked
batch index. Between ordinary moves at most three optional positions
can be filled. Counting the advance itself gives at most
4(13,448,351+1) selected rings per advance. Each adds at most one
neighbor, so the chosen R suffices. Stop on first entering the inner
boundary, before any vertical bond there is required. Reflection gives
the same construction on the right.

Use independent clock families for the two sides. A measurable selection
from their full vectors, with deterministic tie breaking, and an independent
static strip gives the same cost law as the corresponding static construction.
The two good-policy events are used on this auxiliary space. In particular
the cost of a path is never obtained by reversing a sequence of clock rings.

## A check that does not require the price search

Let d = |i−j|. If d = 0, the horizontal path has mean cost four. Otherwise
orient the forward direction from i toward j. Retain the occupied sites of
the leading row and the preceding row. Relative coordinates are x = 0,…,4
and y = 0 or −1. Start with (0,0) only. If the front is at physical height
i + r sign(j−i), then before the last advance 0 ≤ r < d. All sources,
internal targets and the next row lie between −H−1 and H+1.

Allow each ordered nearest-neighbor bond from a retained vertex to an
unoccupied vertex in the same two rows. Also allow a forward arrow at
each occupied site of the leading row. It advances the front, leaves
just the arrival in the new leading row, retains the old leading row
behind it and discards the old rear row. Stop at d advances. There is
at least one forward arrow at every state, and an internal move adds
one of at most nine missing sites. Thus at most 10d jumps are needed.
Afterward at most four horizontal steps suffice. Conditional on the
history up to that stopping time, their expected total cost is at most
four by the strong Markov property of the clocks.

### Decoding the witness

Each line after the header of `strip-potential.txt` is an integer triple
A, B, V. Bit x of A marks (x,0) and bit x of B marks (x,−1). The front
mask A ranges from 1 to 31 and B from 0 to 31. The normalized price V
is in millionths of a time unit. The starting pair (1,0) has price
773376. The fully occupied state (31,31) has price zero, the minimum.
The file contains all 992 states, including states which are unnecessary
for a specific starting point.

For an arrow e from state s to state u let a(e) be 1 for an advance
and 0 otherwise. The certificate consists of the range bound and

    sum over e out of s of [V(s) − V(u) + 535262 a(e)] ≥ 1000000.

Outgoing arrows are counted with multiplicity. For example, with front
sites 1 and 3 occupied and site 2 vacant, the arrows from both sites
to 2 have the same effect but are distinct rate-one opportunities.
There are 4,032 horizontal arrows, 2,480 internal vertical arrows and
2,560 advances across the 992 states.

With q outgoing arrows, the next waiting time Δ has conditional mean
1/q and each arrow has probability 1/q. Dividing by q and rearranging
the displayed inequality gives

    E[1000000 Δ + V(u) − V(s) − 535262 a(e) | s] ≤ 0.

Sum to the d-th advance, padding with zero increments after stopping.
The price terms telescope and the number of advances is d. By joint
discovery and the common clocks, passage in the full strip is no slower
than this policy. Including the final horizontal steps proves

    E Cᵢⱼ ≤ 4 + (773376 + 535262 d)/1000000.

## Reproduction and tests

Run `python3 -IB check_strip.py --local-only` for direct verification of
the witness. This needs only that script and the text table. It constructs
the states as sets of physical coordinates and checks the local inequalities
before any price regeneration. The integer slacks range from 0 to 10 and
52 are zero.

The full command `python3 -IB check_strip.py` also starts at zero and
reconstructs the witness. At each sweep take the ceiling of (1000000
plus the sum of destination prices) divided by the number of outgoing
arrows. Use the input price on advances and the new price on internal
moves, processing larger sets first. Subtract the fully occupied price
after each sweep. After 23 sweeps the entire table agrees. On sweep 24
the maximum increment before normalization is 535262.

The checker tests three wrong inputs in memory. Keeping the same prices,
535261 violates 250 local inequalities. Lowering the start price by 100
violates its local test. Merging arrows with identical advance flags and
destinations leaves 6,652 transitions and breaks the certificate. These
tests concern the supplied witness. They do not prove an optimal slope.
