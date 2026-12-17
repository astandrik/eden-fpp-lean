# Candidate 12926 · Independent arithmetic

These offline checks address the original submission by [lettuceclashroyale-dev](https://github.com/lettuceclashroyale-dev/left-to-solve-biology/tree/080b1a4ed69f8b1188de5890f33208090f38f597/evidence/eden-fpp-time-constant-z2/lettuceclashroyale-dev-3). They do not execute the author's code. The proposed closed interval is $[0.400137598881,0.409916939894]$. The exact arithmetic gives strict inequalities at both ends. The original lower process and the G01 process used in the companion v5 proof are distinct.

## Source material

Supply an external directory with the three original files from commit `080b1a4ed69f8b1188de5890f33208090f38f597`. The files must have these SHA-256 digests.

| File | SHA-256 |
|---|---|
| `README.md` | `36ae9b5d5d77ec4f8673fa7fabfbdbb7997b0ee83183166e4f851b6f44a0f9cb` |
| `claim.json` | `24d44947494c0f008174cb796922cb07c121e2629b617e4168b5c84776940576` |
| `run.py` | `b0bcdef1981463f718f689ec3f0ae1110fa63c9ea22d53a685cafc3ff7cde433` |

## Recompute both sides

Use Python 3.12 with the standard library from the extracted `independent-check` folder. The source file of the candidate is read as literal numerical data through the abstract syntax tree. No Lean installation, v4 distribution or network access is used by these commands.

~~~sh
set -eu
shasum -a 256 -c SHA256SUMS
export ORIGINAL=/absolute/path/to/lettuceclashroyale-dev-3
python3.12 -IB check_lower.py --source "$ORIGINAL"
python3.12 -IB upper/check_upper.py full --source "$ORIGINAL" --witness witness.json
~~~

## Lower witness

The independent verifier uses integer matrix products and an exact rational last step. [verify.json](lower/verify.json) records 111 blocks with 3,758,016 interior contacts, 368 end inequalities and the final bound. A separate pointwise calculation checks every one of the 368 end inputs and 555 direct pairs, covering the locations of the maxima in all 111 blocks. Additional tests address the scalar inequalities, profile transitions and mutations. See [full-controls.json](lower/full-controls.json) for its exact scope. The wrapper reruns all three scripts and compares the complete output bytes with the records.

There is one correction to the [original explanation, line 135](https://github.com/lettuceclashroyale-dev/left-to-solve-biology/blob/080b1a4ed69f8b1188de5890f33208090f38f597/evidence/eden-fpp-time-constant-z2/lettuceclashroyale-dev-3/README.md#L135). With rational $Z_i$ the right term is $-4D^4 Z_i a$. The code reads $D Z_i a$, multiplies by $-4D^3$ and then pairs with $D^2 b'$. This yields the correct $D^6$ scaling. [A counterexample](lower/readme-control.json) evaluates both interpretations and shows that the extra power can change the sign and violate the allowance. The numerical input and program agree with the corrected formula.

## Upper witness

The direct integer computation reconstructs the complete set of 1,196 blocks over the 20 original gaps. It checks 49,772,736 contacts, including 24,696,936 zero values, with no negative value. It compares every block and all 20 ordered digests, plus the final reciprocal, with the earlier local records. The optional numerical witness here is byte-identical to `proof/rebuild/witness.json` in the v5 kit. The [upper guide](upper/BRIDGE-UPPER.md) describes the additional comparisons.

## Scope

This archive records internal numerical reproduction, including checks that can detect a sign or scaling error. The proof of the infinite-lattice bounds, the point and line statements on one field and the convergence theorem are in the separate `eden-fpp-v5-lean.zip` kit. The two sets of contact counts differ because the finite domains and packing are different. No public verification or claim of peer review follows from these local records.
