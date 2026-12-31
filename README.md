# Improved Certified Bounds for the Axial Time Constant in Exponential First-Passage Percolation

Anton Standrik · [alphaXiv AI Track](https://www.alphaxiv.org/abs/2612.eden-fpp-lean) · [Preprint DOI](https://doi.org/10.83249/7p4k-9p26)

## Version 7

[Version 7 preprint](https://www.alphaxiv.org/abs/2612.eden-fpp-leanv7) · [Release files](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v7) · [Proof guide](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v7/edition7/README.md) · [Joint theorem](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v7/edition7/proof/src/ArticleRim7.lean) · [Sources and credit](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v7/edition7/proof/SOURCES.md)

For the Lean proofs and numerical certificates, cite [the version 7 software archive](https://doi.org/10.5281/zenodo.25830782) (`10.5281/zenodo.25830782`). The [tagged tree](https://github.com/astandrik/eden-fpp-lean/tree/eden-kernel-v7/edition7) contains this edition. The source files on the default branch belong to the earlier development.

## Version 6

[Software archive on Zenodo](https://doi.org/10.5281/zenodo.25464297) · DOI `10.5281/zenodo.25464297`

Give each undirected nearest-neighbor edge of the square lattice an independent rate-one exponential weight. The limiting time per unit distance along a coordinate axis satisfies

$$
0.401430268786 \le \mu(e_1) \le \frac{10^{17}}{244506386786418781} < 0.408987271516.
$$

[Download the paper and proof kits](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v6) · [Version 6 guide](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v6/edition6/README.md) · [Lean statements](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v6/edition6/proof/src/ArticleV6.lean) · [Verification](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v6/edition6/proof/reference/README.md)

The lower bound accounts for two possible gaps behind the leader of each row. The upper bound is due to [s-d-h](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1184). The Lean proof verifies a modified witness that omits three auxiliary arrays. At a distance of one million steps, the passage times to the line and to the axial point both lie in $[397200, 416200]$ with probability at least $0.99999$.

For the exact statements, reproduction steps and sources, see the [version 6 guide](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v6/edition6/README.md) and [credits](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v6/edition6/proof/SOURCES.md).

## Earlier releases

- [Version 5](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v5) proved $0.400234241705 < \mu(e_1) < 0.409916939894$ in Lean. The upper witness is due to lettuceclashroyale-dev. [Version 5 guide](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v5/edition5/README.md).
- [Version 4](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v4) proved $0.40<\mu(e_1)<0.41$ in Lean.
- [Version 3 guide](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v3/edition3/README.md) and [its three proof packages on Zenodo](https://doi.org/10.5281/zenodo.25305549).

## Historical numerical supplement

The files and instructions below describe the earlier supplement on the default branch. For the current results use the versioned proof above.

On the undirected square lattice with independent mean-one exponential bond
weights the interval certified here is **[0.3843339737, 0.434953314]**.
The lower program from PR 451 produces the tables. The extra lower scan
at rate 1.3728496 and the upper program with 13 row residues are part of
this supplement. The public PR outputs alone give different numbers.
See [SOURCES.md](SOURCES.md) for attribution and exact inputs.

## Numerical methods in this earlier supplement

The numerical claims are unchanged. The [rate schedule](axial-proof.md)
distinguishes candidate generation, the original validation rate and the
refined scan. The [plane lemma](PLANE.md) gives the physical interpretation
of the 13 residues. An [independent Burnside calculation](BURNSIDE.md)
counts ordinary words directly using cyclic constraints. To reproduce it
without the large graph, use the standard library only.

```sh
python3 -IBS burnside.py --details
python3 -IBS burnside.py --self-test
python3 -IB verify.py --burnside
```

The first command requires only `burnside.py`. The second compares
the recurrence with explicit orbits on seven and eight rows. The third
checks the count against the archive and the 13-row export.

## 1. Quick verification

Extract the archive and work inside `eden-fpp`. Use Python 3.12 with
assertions enabled. The following commands need only the standard library.

```sh
python3 -IB verify.py --point
python3 -IB check_strip.py --local-only
python3 -IB crosscheck.py
```

The first command checks SHA-256 digests, the ordinary-word counts, the 992-state strip, the saved
integer controls and the finite probability calculations. It includes
the other two tests. The direct strip check only needs its script and
`strip-potential.txt`. A separate regeneration verifies the prices starting
from zero. The two independent arithmetic implementations reproduce the
displayed enclosures. There are 13 record mutations, additional strip
tests, and a negative dependence example. For a full scan of the large
tables follow Section 2.

At n = 1,000,000 write L for passage time to the line and T for passage time
to the fixed point. Each row has its own thresholds.

| Event | Probability at least |
| --- | ---: |
| 384326 ≤ L ≤ 435712 | 0.995040162892 |
| 384326 ≤ T ≤ 439102 | 0.995022872069 |
| 384326 ≤ L ≤ 435810 and 384326 ≤ T ≤ 439165 | 0.995073164971 |
| 384327 ≤ L ≤ 436800 and 384327 ≤ T ≤ 440165 (an earlier set of thresholds) | 0.999899983576 |

The mean of T is in [384333.9737, 437508.362247].
[The numerical argument](axial-proof.md) and [the strip proof](STRIP.md)
explain the transfer to a specified height and the use of the two spaces.

## 2. Regenerate the large inputs

Use a POSIX host with Docker, Python 3.12 and clang++ with C++17 and
signed 128-bit integer support. The extension checkers build in temporary
directories. Allow several GB of temporary storage and memory, and
several minutes per command. Use a trusted Docker image. Building it may
require network access. The tag is the upstream requirements identifier,
not a digest of a uniquely pinned base image. The verified numerical
environment was Python 3.12 and NumPy 2.2.6 on linux/arm64.

```sh
set -eu
docker image inspect lts-biology-run:ba0c7bb96b07 >/dev/null 2>&1 || docker build -t lts-biology-run:ba0c7bb96b07 docker
python3 -IB verify.py --small
python3 -IB verify.py --certificates
mkdir -p replay
python3 -IB verify.py --scalar lower > replay/lower.log
python3 -IB verify.py --scalar upper > replay/upper.log
python3 -IB link.py replay/lower.log replay/upper.log
```

On macOS, if standard headers are missing, first run
`export SDKROOT="$(xcrun --sdk macosx --show-sdk-path)"`.
On a different platform the floating-point proposals may differ. The
verification requires the recorded integer arrays and all integer tests.

- `--small` checks the nine-row regression graph. Its output is diagnostic.
- `--certificates` runs the two original Python programs separately in
  offline, read-only containers with one CPU, 2 GiB and a 600-second inner
  timeout. A timeout is inconclusive. The lower proposal prints 0.3843338617.
  Its secondary upper bound is unused. The second program prints 0.434953314.
- `--scalar lower` exports the ten hashed tables, independently checks
  positivity, tests signed transfers at ten rates including 1.3728496 and
  1.3728495, and checks rejection of an altered entry. Only the complete
  successful scan at 1.3728496 is needed for the stronger lower endpoint.
- `--scalar upper` exports the 13-row graph, checks physical support,
  reproduces all nine mean sweeps and the three positive tilts, and compares
  the graph digests with the recorded audit. The finite calculation uses 0.014.
- `link.py` reads both new logs, checks the controls against the original
  program records and the separate fixed-policy export, then uses the new
  numbers to re-evaluate the exact formulas. Its final line begins
  `PASS: the two scalar replays`.

## 3. Lean verification

The toolchain is Lean 4.33.1 with Mathlib at
`0df444a360eaa60ab8c11dca51a86af692955474`. On a new machine install
[elan](https://lean-lang.org/install/), Git and a C toolchain. Initial
dependency preparation requires network access and several GB. The small
Lake project supplies the dependencies. The Python verifier compiles the
article modules into an empty directory.

```sh
export LEAN_NUM_THREADS=1
(cd lean && lake exe cache get Mathlib)
(cd lean && python3 -IB ../verify.py --lean-project .)
```

Alternatively run `python3 -IB verify.py --lean-project /path/to/pinned/project`
where that directory already has the required repositories and compiled
dependencies under `.lake/packages`. All nine revisions and tracked files are
checked. The incoming Lean search path is replaced. For the 17 modules of
this historical chain use `--draft-project` instead of `--lean-project`.
Use `--harris-project` for the six Harris modules. For only the new plane lemma use `(cd lean && python3 -IB ../verify.py --plane-project .)` with the same prepared dependencies.

Expect 187 distinct axiom lists across 57 modules in the full check,
83 across 17 for the earlier conclusions, 35 across six for Harris
and 12 across two for the plane lemma.
The allowlist is `propext`, `Quot.sound`, `Classical.choice`.
The selected modules are also replayed with Lean's `leanchecker`.
[HARRIS.md](HARRIS.md) specifies the conditional statements and exact
scope. Earlier comparison modules retain their historical constants.

This historical computation was partially formalized. Hashes
detect accidental changes but cannot authenticate an untrusted source.
