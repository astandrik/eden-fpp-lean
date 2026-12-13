# Counting ordinary words without the address tables

This check counts the finite set of ordinary words admitted by the rules
in Section 5, up to rotation and reflection. The Python program
[burnside.py](burnside.py) uses only the standard library. It does not import
the producer, read its tables, take a graph file as input or use the expected
counts in its computation. Run it from any directory with Python 3.12.

```sh
python3 -IBS burnside.py --details
python3 -IBS burnside.py --self-test
```

The first command reports the three inventories. A line beginning with
`fix` gives n, the selective-rule flag, the phase, the leader separation
(0 outside T), the identity count, the sum for nonidentity rotations,
the sum for reflections, the group size and the resulting orbit count.
The second command checks the prefix recurrence and symmetry factors
against direct enumeration on two small cycles. Run
`python3 -IB verify.py --burnside` to compare the independent result
with the saved fixed-point sums and the 13-row graph export.

## The words being counted

A word has n row letters in cyclic order. Each ordinary letter records
a set of lags, encoded as a bit mask with bit i for lag i. The numbered
letters below follow the [13-row program](evidence/eden-fpp-time-constant-z2/astandrik-9/README.md).
The index in the list starts at zero.

| Phase | D | Masks in letter order |
| --- | ---: | --- |
| G | 4 | 0, 16, 8, 4, 12, 7, 15, 31 |
| O | 3 | 0, 8, 4, 2, 6, 3, 7 |
| T | 3 | 0, 8, 4, 2, 1, 5, 3, 7, 6 |
| M | 2 | 0, 4, 2, 1, 3, 6 |

The minimum lag is the first occupied bit. For an empty row use D+1
under the previous rule and D under the selective rule. In the latter
case a first occupied site exactly at D (letter 1) must pass the
neighbor test in Section 5. This test is invariant under changing a
neighboring minimum from D to infinity. The change to the charge is
also important. The previous rule tests thresholds 0 through D, while
the selective rule tests only 0 through D−1. Both use a cap of six.

The program states the admissible domains in `domains` and the local
exclusions in `allowed`. Each exclusion involves at most four consecutive
letters. For example, in phase O the word cannot have two neighboring
letters from {3,5} flanked on both sides by letters below 2. Phase O
must also contain a minimum of 1. Phase M requires at least three leaders
and a backed leader (letter 4) in every cyclic run of leaders. Its letter
5 must have neighbors 4 and 0 in either order. These are restrictions on
the comparison policy. The counts make no assumption that every listed
word is reachable from the seed.

## Burnside's formula

For a finite group acting on a finite set, count pairs (word, symmetry)
fixed by that symmetry. Each orbit contributes exactly the group size
because orbit size times stabilizer size equals the group size. Dividing
the sum of fixed-point counts by the group size therefore counts orbits.

First fix the leader positions in the one- and two-leader phases. Every
orbit meets that slice, and symmetries relating two points in it are
exactly the setwise stabilizer of the chosen positions.

- **G and O.** Put the unique leader at 0. Only the identity and the
  reflection i ↦ −i remain.
- **T.** Use the smaller cyclic separation d from 1 to ⌊n/2⌋ and the
  unordered pair {0,d}. For 2d < n the stabilizer consists of the
  identity and i ↦ d−i. For 2d = n also include the half-turn and
  i ↦ −i. An adjacent pair can have a bare leader at 0 in this count.
  There must be a backed leader, so some representative can use the
  producer's backed anchor. Nonadjacent leaders are both backed.
- **M.** Count all cyclic words before quotienting by the full group
  of size 2n. A word with a letter 5 can be oriented to start with
  4,5,0. A word without 5 has a backed leader. Consequently the
  producer's choice of anchor does not exclude a valid orbit.

For each nonidentity symmetry the code labels the cycles of the
permutation i ↦ k ± i. A cycle uses one common letter drawn from the
intersection of its position domains. The direct cyclic checks count
the valid assignments. In phase M, conjugating by a rotation adds an
even offset to a reflection. This yields one reflection class at odd
n and two equally sized classes at even n.

### Identity contribution

The prefix recurrence remembers the first three and last three letters,
the sum of positive rises of the minimum lag, its maximum, and the
phase-specific leader and run data. Appending a letter checks one
four-letter pattern. The three remaining patterns are checked across
the seam. The first minimum is zero, so the final rise back to the
first position contributes zero. The charge is the sum of rises minus
the maximum. A prefix can be discarded when its rise exceeds six plus
the largest possible minimum. For the direct checks we instead count
components at each threshold.

In M, the identity computation temporarily requires position 0 to
carry letter 4. If a word has b backed leaders, count such rooted
words with weight n/b. Indeed, among the labelled words with fixed b,
there are b choices of a marked backed leader per word. By rotation
the same number of marked words have that mark at each position.
The weight removes this temporary rooting even for periodic words.
A common denominator lcm(1,…,n) keeps all arithmetic integral.
The run at the end can wrap into the backed leader at the start.

## Results

| n, rule | G | O | T | M | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| 12, previous | 2,905,521 | 4,503,917 | 4,734,601 | 3,291,146 | 15,435,185 |
| 13, previous | 10,172,343 | 16,774,967 | 17,021,250 | 13,372,253 | 57,340,813 |
| 13, selective | 749,793 | 2,376,500 | 3,112,212 | 7,209,846 | 13,448,351 |

For the selective rule, the six T contributions in order of increasing
separation are 2,029,715, 249,586, 217,952, 206,934, 204,282 and 203,743.
In M the identity fixes 187,201,821 words. Each of the 12 nonidentity
rotations fixes only the all-4 word, since 13 is prime. Each reflection
fixes 19,551 words. Thus (187201821 + 12 + 13·19551)/26 = 7209846.
The 24-bit target field accommodates the selective graph.
The 13-row count with previous rules is a combinatorial comparison.
We do not claim a price certificate for that larger set.

Multiplying by eight gives 107,586,808 word-mask entries, including
unreachable masks. Restricting to G and O gives 25,010,344 start entries.
These counts do not validate rates or closure. Those checks use
[wide_scalar.cpp](extensions/wide/wide_scalar.cpp) on the actual graph.

## Controls

On seven rows with selective retention the direct test finds 4,501
orbits. On eight rows with previous rules it finds 57,736. These tests
enumerate complete words, apply the cyclic predicates and take a minimum
over explicit transforms. They exercise an odd and an even cycle,
including the opposite pair in T. The small test and recurrence share
the letter predicates. The independent comparison to the full implementation
is the agreement with the graph export, not a second proof of those predicates.
