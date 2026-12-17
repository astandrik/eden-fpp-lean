# Independent arithmetic check for the upper bound in candidate 12926

This small package checks the upper witness submitted by lettuceclashroyale-dev to Left to Solve for the axial Eden problem. It uses Python 3.12 and its standard library. The checker runs locally on one CPU. It needs no Lean installation, source build, prior Eden release, solver, network service or third-party Python library.

## Inputs

Supply the three original files from the [candidate directory at commit 080b1a4ed69f8b1188de5890f33208090f38f597](https://github.com/lettuceclashroyale-dev/left-to-solve-biology/tree/080b1a4ed69f8b1188de5890f33208090f38f597/evidence/eden-fpp-time-constant-z2/lettuceclashroyale-dev-3). Keep the exact bytes in a separate local directory. The verifier checks these SHA-256 values before parsing the inputs.

| File | Bytes | SHA-256 |
|---|---:|---|
| README.md | 47,137 | `36ae9b5d5d77ec4f8673fa7fabfbdbb7997b0ee83183166e4f851b6f44a0f9cb` |
| claim.json | 51 | `24d44947494c0f008174cb796922cb07c121e2629b617e4168b5c84776940576` |
| run.py | 181,612 | `b0bcdef1981463f718f689ec3f0ae1110fa63c9ea22d53a685cafc3ff7cde433` |

The program reads the submitted Python as a syntax tree. It extracts seven literal integer arrays labelled TRANSFERS, OFFSET, KERNEL, ROWS, SKEW_Y, SKEW_Z and COEFFICIENTS. It never imports or executes the submitted program. The upper endpoint of the claim is the only submitted numerical bound checked here. Preserve the submitted README for the mathematical argument in its Sections 6–9.

## Commands

Run from the directory containing `check_upper.py`. Set `SOURCE` to the directory containing those three files. Use Python's isolated mode with bytecode writing disabled. Assertions must stay enabled.

~~~sh
SOURCE=/absolute/path/to/lettuceclashroyale-dev-3
python3.12 -IB check_upper.py inputs --source "$SOURCE"
python3.12 -IB check_upper.py mini --source "$SOURCE"
python3.12 -IB check_upper.py full --source "$SOURCE"
~~~

To compare the input with the optional numerical file from the Eden v5 proof package and save a machine-readable result, use the following form of the full command. Choose a new output path outside any sealed release tree. Its parent directory must already exist.

~~~sh
python3.12 -IB check_upper.py full --source "$SOURCE" \
  --witness /absolute/path/to/proof/rebuild/witness.json \
  --out /absolute/path/to/new-upper-result.json
~~~

The optional comparison is available in all three modes. It checks the exact bytes of the supplied witness, then compares all eight signed coefficients and all 2,215 transfers in order, including their mask and two indices. The expected witness SHA-256 is `b3a92e82a843c914e7b76db73bc2f6a40da58ac081230ba3867e53305143959b`. The numerical witness is separate from this kit.

| Mode | Newly computed contact checks | Other checks |
|---|---:|---|
| `inputs` | 0 | File hashes, literal syntax, dimensions, signs, symmetry, speeds, 21,384 label-mass checks, 10,608 mass-map tests, reference integrity |
| `mini` | 541,008 | Five individual blocks and all eight blocks of gap 19, including its digest |
| `full` | 49,772,736 | All 1,196 blocks and every gap digest, followed by the complete numerical summary |

The full command starts from the input arrays each time. It has no resume path, precomputed sign table or skip flag. The first two modes cannot report a full match. The optional output is written only after the selected mode succeeds. No existing result is overwritten.

## What is recalculated

The lower of the two leaders is at zero and the higher at gap \(d\). Each row retains the leader and the available sites among the three preceding columns. Mask bit \(j-1\) records a missing site at offset \(-j\). For each exterior, the thresholds run from \(-19\) through 48 with the three labels \((1,1),(-1,1),(0,-2)\) in that order. There are 204 labelled inputs on each side.

At \(d=0\) the checker orders the two masks and uses 36 pairs. At \(1\le d\le18\) it uses all 64 pairs. At \(d=19\) it uses the eight pairs whose lower mask is zero. The submitted support and commutator argument reduces larger gaps to this last case **with absolute exterior messages held fixed**. In particular, moving a lower leader from gap 20 to gap 19 changes its relative threshold \(x\) to \(x-1\). Threshold 48 can still contribute at gap 20. This kit uses the original 19-gap reduction and the extended 204-by-204 layout.

With the notation of the submitted README, the first field on the neighboring side is \(G_j b=K_jPb\). The checker forms the row operator
\(Q_i=2H_i+4V_{ij}+4Y_i-(UK_i-K_iU)\).
It applies that operator to \(PG_jb\), uses the self-adjoint \(P\) in the pairing and adds the direct skew and signed mass terms. The latter uses the early aggregate and three recovered masses per level. Each contact is the sum of the two orientations with the exterior arguments exchanged.

All entries are unbounded signed Python integers. The implementation does not pack neighboring digits. It uses the positive denominator \(6B^2CD^5=6\cdot10^{114}\), with \(B=10^{13}\), \(C=10^{28}\) and \(D=10^{12}\). Every contact is tested for negativity before serialization. The clock fields are outside the numerical comparison.

## Reference receipts and acceptance

The 22 files under [reference](reference) are byte-for-byte copies of the original independent calculation's receipts. Their hash also binds the old producer identifiers, including the two source hashes in [inputs.json](reference/receipts/inputs.json). Those historical identifiers describe the original producer. This kit uses a portable input loader and driver. The computational functions from `def add_to` through `run_gap` are unchanged. The SHA-256 of that source block is `7017ecfbc37a9c1aed4f95b4a18a8e48820486a1138343c7ef36a2ba8e490bcc`.

Each gap receipt records the minimum positive value and its address, maximum, count, number of zeros and largest absolute single-face value for each ordered mask pair, plus a hash covering every numerical contact in the gap. The full verifier compares every one of these fields. The only fields omitted when comparing a new calculation with the historical JSON are `seconds` and `cpu`. Integrity checks on the historical files themselves cover all bytes, including those fields.

The digest for each gap hashes the nonnegative integer numerators serialized as 64 bytes each, least significant byte first. Ordering is lexicographic by lower and higher mask, then by the higher threshold and its label, then by the lower threshold and its label. The combined digest hashes the concatenation of the twenty binary SHA-256 values in increasing gap order.

The expected last two lines of a successful complete calculation are

~~~text
FULL MATCH 8b811d9d1f81d74c9f8d83cc26af3f47626281e26b5da92d0d2681f43a3b5d0e
Reciprocal 1250000000000000000000000000/3049398252060039823775354921 < 0.409916939894
~~~

The recorded totals are 24,696,936 zeros and 25,075,800 positive contacts. The least positive value occurs, for example, at \((d,u,v,x,r,y,s)=(0,0,0,28,0,13,0)\). The sign test is exact even there. The weighted shift sum gives \(v=24395186016480318590202839368/10^{28}\). Exact integer comparison places \(1/v\) strictly between 0.409916939893 and 0.409916939894.

## Scope and credits

The analytical argument about the growth coupling, the drift, the two open ends, the limit, and the reduction of infinite exterior ranges to this finite set is separate. Under those arguments the conclusion is \(\mu\le 1/v<0.409916939894\). A numerical match establishes the finite arithmetic for the named data. This checker provides neither a kernel replay nor a certification of the lower endpoint or an independent scientific review.

The row construction and original arithmetic approach come from s-d-h, PR 735. The mass correction was developed by mrcoven94, including PRs 839, 854, 897 and 1014. The new witness was supplied by lettuceclashroyale-dev in candidate 12926. The independent scalar verification and this portable driver were prepared in the Eden investigation directed by Anton Standrik with Codex assistance. The separately supplied programs and original upstream Lean sources are absent from this distribution.
