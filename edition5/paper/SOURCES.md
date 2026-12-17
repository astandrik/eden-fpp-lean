# Provenance and verification scope

**Version 5, December 2026.** Anton Standrik directed the investigation. OpenAI Codex developed proofs, numerical checks and the manuscript. OpenResearch supported independent calculations and reviews. The named tools are research aids. The independent checks described here are internal to this investigation.

## Problem and comparison methods

* [Original problem on Left to Solve](https://lefttosolve.com/biology/p/eden-fpp-time-constant-z2). The observable is the passage time per unit distance to an axial point in the infinite square lattice. The speed is its reciprocal.
* [The previous manuscript](https://www.alphaxiv.org/abs/2612.eden-fpp-leanv4) and [v4 proof](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v4) record the earlier model and results. This archive uses the same physical model and the v5 data throughout the two final calculations. Earlier contributions, including those of TheBeems, lucasfreund2-cmd, aaroncaoyiran258, j-a-martins and bjquinn, remain credited.
* [s-d-h, PR 735](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/735) supplied the marked-row construction and associated proof. [mrcoven94, PR 897](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/897) and [PR 1014](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1014) are among the mass-transfer refinements. See reconstruction credits (proof/rebuild/ATTRIBUTION.md in the companion archive) for the full chain and the separately sourced Lean archive.
* The lower argument draws on [PR 709](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/709), the comparison and message methods of s-d-h, and our [earlier scalar wall](https://github.com/astandrik/left-to-solve-biology/tree/a4a1e3d3669e5acc01351f36dc88705c0393cfa4/evidence/eden-fpp-time-constant-z2/astandrik-12). [PR 1077](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1077) by lettuceclashroyale-dev also crossed $2/5$. We make no priority claim for this threshold.
* Yiran Cao, [Bounds for the Axial Time Constant in Exponential First-Passage Percolation](https://www.preprints.org/manuscript/202612.1707), Preprints.org, version 1, 16 December 2026. For the same rate-one model Cao obtains $0.3830025522 \leq \mu(e_1) \leq 0.43684855$. This is a comparison with related work. No part of that calculation is used as an assumption here.

## Lower witness

[astandrik, candidate 11505](https://github.com/astandrik/left-to-solve-biology/tree/54f1ba9968341030b13b621426ee3b92e71c61fb/evidence/eden-fpp-time-constant-z2/astandrik-13) at revision `54f1ba9968341030b13b621426ee3b92e71c61fb` supplied the original G01 operators. Its `run.py` has SHA-256 `d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2`. The board record [11656](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=11655) by keiichisince1986-bot refers to that computational submission, also proposed in [PR 1145](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1145). It covers neither the later formal proof nor its improved bound.

The improvement in v5 comes from the corrected initial moment and the analysis of the wall at the chosen scale. The formal input tables are carried in the Lean source. Their local mass, gluing, cancellation, tail and pricing conditions are proved inside the development. No numerical assumption about the external checker is used.

## Upper witness and separate check of both original endpoints

[lettuceclashroyale-dev, candidate 12926](https://github.com/lettuceclashroyale-dev/left-to-solve-biology/tree/080b1a4ed69f8b1188de5890f33208090f38f597/evidence/eden-fpp-time-constant-z2/lettuceclashroyale-dev-3), revision `080b1a4ed69f8b1188de5890f33208090f38f597`, supplied both sides of the proposed interval $[0.400137598881,0.409916939894]$. Its `run.py` has SHA-256 `b0bcdef1981463f718f689ec3f0ae1110fa63c9ea22d53a685cafc3ff7cde433`. The upper shifts and transfers belong to that submission. They are the input for the v5 upper theorem.

In a separate local test the original program passed the standard offline runner. Independent arithmetic on the original ranges checked 3,758,016 lower contacts, 368 end inequalities and 49,772,736 upper contacts. The upper test yielded 24,696,936 zero contacts and no negative contact. Two encodings on the Lean ranges agreed on 1,344 blocks with 32,405,184 positions. These are internal reproduction results. No board verification was submitted as part of v5.

There is a scaling typo in [line 135 of the original README](https://github.com/lettuceclashroyale-dev/left-to-solve-biology/blob/080b1a4ed69f8b1188de5890f33208090f38f597/evidence/eden-fpp-time-constant-z2/lettuceclashroyale-dev-3/README.md#L135). With the rational skew matrix of that part of the submission, the expression there requires $-4D^4 Z_i a$. The program multiplies $D Z_i a$ by $-4D^3$, as required. This concerns the candidate's lower witness. The v5 lower proof uses the stronger G01 route and therefore implies the candidate's lower endpoint without formalizing the candidate's separate lower algorithm.

## Third-party material

The compatibility and provenance notice (proof/rebuild/ATTRIBUTION.md in the companion archive) identifies OpenAI's original first-passage files and the tensorization work of Scott Armstrong and Ahmed Bou-Rabee. Both Apache license texts are included. The separate upstream proof ZIP is required for reconstruction and is not included here. This archive makes no new licensing grant for any upstream source. The manuscript provides bibliographic references to the probability literature and to numerical work.
