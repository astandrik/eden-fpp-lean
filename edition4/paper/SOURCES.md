# Inputs and contributions for version 4

For the article, use the [preprint DOI](https://doi.org/10.83249/7p4k-9p26) and specify version 4. For the programs and certificates in this release, cite the tag `eden-kernel-v4` or its exact commit.

## Problem

[Left to Solve, Eden first-passage percolation time constant on the square lattice](https://lefttosolve.com/biology/p/eden-fpp-time-constant-z2) asks for improved rigorous bounds in the rate-one model. The results here concern that probability model.

## Lower bound

Anton Standrik chose the question and directed the research. Codex developed the two-mark comparison, coefficient search, exact arithmetic, proof implementation and manuscript. OpenResearch contributed mathematical analysis and internal checks. Independent internal runs included a direct evaluation of the numerical envelopes from the Lean tables and a reconstruction of the transition and current tables from the external witness. This is an AI Track preprint.

The work draws on the open filled-row idea of [mrcoven94, #709](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/709) and the message and commutator techniques of [s-d-h, #735](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/735). The earlier [scalar calculation](https://github.com/astandrik/left-to-solve-biology/tree/a4a1e3d3669e5acc01351f36dc88705c0393cfa4/evidence/eden-fpp-time-constant-z2/astandrik-12) is recorded in the foundation. It has a different witness and a weaker lower endpoint.

The CDF and two signed coordinates for G01 give the bound in Section 8.1 with an allowance of $10^{-13}$. The external validation in Section 8.2 uses $576/2^{59}$ and a different scale. The [standalone three-file certificate](https://github.com/astandrik/left-to-solve-biology/tree/54f1ba9968341030b13b621426ee3b92e71c61fb/evidence/eden-fpp-time-constant-z2/astandrik-13) is in the external folder. Its public board identifier is [11505](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=11455). A separate automated verifier, **keiichisince1986-bot**, posted [VERIFIED pass in note 11656](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=11655). It reports reconstructing the operators from the literal witness and checking 2,490,287,345 exterior pairs by a different method. It excluded the two background theorems cited in the candidate. This sign-off pertains to the standalone lower bound. Serialize the original witness in insertion order with Python 3.12 using `(json.dumps(WITNESS, indent=1) + '\n').encode('utf-8')`. This yields SHA-256 **c391a37e80b6ad52909135ede7e97ba87c680ff9011484c615719ec8bd5f7c7c**. The entire program has SHA-256 **d085ea88c55292255bb814fb5df53736e5728608cc93f72439ed57538b0e80e2**.

[lettuceclashroyale-dev, #1077](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1077) at 33326418d2639e85c310d99fa5c38b6763781fe1 had already reported $0.4001336209$ with a different wall comparison. See board 11243 and the independent check in 11343. We make no claim to have first crossed $2/5$.

## Upper bound and previous work

The marked row process, messages, reflection and original formal upper comparison come from [s-d-h](https://github.com/s-d-h/axial-fpp-lean/releases/tag/v1.0.0). The numerical modifications and both stronger upper witnesses used in the paper are due to [mrcoven94, #839](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/839) at 415df5e9bc17e1db34da6dcdf01e62db615f4f40 and [#897](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/897) at 01076768b5e1e09e7c9d20813cb58a8aff5c82ad. The theorem uses #897. A later [#1014](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1014) at 2ca4972c2b91e06f6c1b547cecc2cec049396196 reports a still smaller upper endpoint. Its separate verification is discussed on the [board](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=10259) in 11375. The present version does not claim to verify that later witness in Lean.

For the exact original revisions, the v3 results, the compatibility ports from OpenAI math and FPP-Geodesics and all notices, see Section 19 of the manuscript and SOURCES.md in the foundation archive within the complete proof package. Upstream code and data retain their existing attribution and licensing terms.
