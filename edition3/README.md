# Eden FPP · Version 3

Anton Standrik · December 2026 · [Paper](https://www.alphaxiv.org/abs/2612.eden-fpp-lean) · [Version 3 release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v3) · [Article source](eden-fpp-v3/eden-fpp-v3.tex)

The [final Lean statement](eden-fpp-v3/lean/EditionThree.lean) contains all three theorems. It uses one product of independent Exp(1) weights on the undirected nearest-neighbour edges of the square lattice. The same deterministic μ is the almost sure and L¹ limit of Tₙ/n, where Tₙ is the time from the origin to (n, 0). The [independent transcription](eden-fpp-v3/lean/Independent.lean) writes out the product law and the infima over all finite walks. The kernel checks it by direct application of the final theorem.

**0.384334085775197 < μ < 0.434953309074252** and **2.29909734938 < 1/μ < 2.60190297195**.

At n = 1,000,000 let L denote the time to the vertical line through (n, 0), and T the time to that point on the same field. The mean satisfies **384334.085775197 < E T ≤ 437507.57932**.

| Event | Lower bound in version 2 | Lower bound in version 3 |
|---|---:|---:|
| 384326 ≤ L ≤ 435712 | 0.995040162892 | 0.995226630050 |
| 384326 ≤ T ≤ 439102 | 0.995022872069 | 0.995142610811 |
| 384326 ≤ L ≤ 435810 and 384326 ≤ T ≤ 439165 | 0.995073164971 | 0.995213141310 |
| 384327 ≤ L ≤ 436800 and 384327 ≤ T ≤ 440165 | 0.999899983576 | 0.999910001189 |

The last two intervals use different thresholds from the separate events. In `EdenWalk.joint_precision`, the lower bounds from the rounded tails before the final truncation are 0.995213141310341851505872 and 0.999910001189023628575826. These are guarantees for the probabilities.

## Reading the proof

- [The main declaration](eden-fpp-v3/lean/EditionThree.lean) is `EdenWalk.version_three`. [The output](results/EditionThree.log) contains its literal type. The axiom reports for all three declarations in this file give only `propext`, `Classical.choice` and `Quot.sound`.
- [The graph model](eden-three-audit/physical/EdenWalk.lean) identifies the field with the coordinate representation. [WalkSteps](eden-three-audit/physical/WalkSteps.lean) treats a closed line threshold on one event of full measure. [InMean](eden-three-audit/common/InMean.lean) proves convergence in L¹. [WalkHarris](eden-three-audit/physical/WalkHarris.lean) applies positive association to the two late events.
- [Theorem 2 as stated in version 2](eden-theorem2-kernel/source/TheoremTwo.lean) and its [sharper probabilities](eden-theorem2-kernel/source/TheoremTwoMargins.lean) use the same positive moment certificate. The [sharper mean](eden-three-audit/physical/WalkMean.lean) uses the ordinary mean prices and a negative exponential moment. It also uses the six-window lower certificate.
- [The complete table](eden-theorem2-kernel/source/TiltAll.lean) contains 13,448,351 words and eight masks per word. The 1,642 segments cover all 6,567 blocks and 107,586,808 states. [Shared-index routing](eden-theorem2-kernel/source/TiltPair.lean) binds the geometry and the eight prices of each successor. [Witness5064](eden-three-audit/physical/Witness5064.lean) proves the exact slack of a selected row. Its global minimality is an observation from a separate scalar scan.
- [The original axial bounds](../KERNEL.md) and [their refinements](../refinements/README.md) are retained. The top-level README and its checksums describe the historical numerical supplement. Version 3 adds only the edition3 directory to the version 2 tag.
- The [proof graph](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v3/eden-proof-map.zip) contains an offline reader, a sorted edge list and rebuild scripts. The main declaration reaches 144,371 local names and 2,768,822 direct references in 4,814 modules. Library declarations are excluded.

## Reproduction from the release assets

Download the three archives below. The GitHub-generated source archives omit the large numerical inputs. Verify the byte digests before extracting them.

| Archive | SHA-256 |
|---|---|
| [eden-paper-kernel.zip](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v1/eden-paper-kernel.zip) | `818268082e77ecd3358d7914abaa2cac369fd93310618dfeab88fefda149fb20` |
| [eden-kernel-v2.zip](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v2/eden-kernel-v2.zip) | `678f5cadb6f087e4c3cb82617db2efcbb11970b81f2950a026ed0ca25757a2e5` |
| [eden-fpp-v3-supplement.zip](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v3/eden-fpp-v3-supplement.zip) | `ca9375476f56124c6afdd8939e09ddc40c13e37aed4d304ef8da7eb26872c775` |

The version 3 supplement is also embedded in the paper. Inside it, the two proof archives are byte-identical to the corresponding standalone assets. [SHA256SUMS](assets/SHA256SUMS) lists all release assets except the checksum file itself.

Use Python 3.12 with assertions enabled, Git, C and C++17 compilers, Lean 4.33.1, leanc and leanchecker. Set `EDEN_LEAN_BIN` to the absolute directory of the Lean executables and `EDEN_PROJECT` to the absolute path of the project containing the nine built packages at the recorded revisions. See the [manifest](../kernel/eden-lower-kernel/source/lake-manifest.json) and [base instructions](../KERNEL.md). Binary comparisons require a compatible object format. The measurements here are on arm64 macOS. Full builds require several hours and substantial free disk space. Once the dependencies are present the verification runs offline.

Begin in a new directory containing the three downloaded ZIP files. Keep the verified work directories until all steps have finished. The table of hashes above already fixes the outer archives. The example below uses the macOS checksum command.

~~~sh
set -e
unzip -q eden-paper-kernel.zip
unzip -q eden-kernel-v2.zip
unzip -q eden-fpp-v3-supplement.zip
(cd eden-fpp-v3 && shasum -a 256 -c SHA256SUMS)
unzip -q eden-fpp-v3/eden-theorem2-kernel.zip
unzip -q eden-fpp-v3/eden-three-audit.zip
unset LEAN_PATH
base="$(pwd -P)"
export EDEN_KIT="$base/eden-paper-kernel"
export EDEN_V2="$base/eden-kernel-v2"
export EDEN_FINITE="$base/eden-theorem2-kernel"
export EDEN_AUDIT="$base/eden-three-audit"
(cd "$EDEN_KIT" && python3.12 -IB verify.py full --jobs 2 --builders 4)
(cd "$EDEN_V2" && python3.12 -IB verify.py full)
(cd "$EDEN_FINITE" && python3.12 -IB verify.py fresh)
(cd "$EDEN_AUDIT" && python3.12 -IB verify_all.py fresh)
(cd eden-fpp-v3/lean && python3.12 -IB verify.py)
~~~

Each command must return zero. The final command ends with `PASS version 3 on one field of unordered lattice edges.` It checks 4,848 input objects and 16 auxiliary files, recompiles WalkHarris in the combined environment, then compiles and replays EditionThree and Independent. It checks 21 near misses, nine corruptions of the test transcript, the graph and [the reference record](eden-fpp-v3/lean/reference.json).

The `audit` modes of the individual kits check archived evidence. For an interrupted fresh finite or common check, follow the corresponding instructions for `full` in the same verified directory. The last check always starts with an unused paper work directory. [The paper supplement guide](eden-fpp-v3/README.md) also gives the PDF build and short arithmetic check.

The [reproduction record](results/reproduced.json) distinguishes the two complete checks of a single finite witness from the clean readback of the distributed files. The standalone run uses the five-window proof of the early tail. In the joint run the six-window proof implies the same early estimate, and the dependent modules are rebuilt. These are internal verifications. They do not establish external scientific peer review.

## Sources and credit

The project grew out of the Left to Solve problem on Eden growth. [The provenance record](../SOURCES.md) identifies earlier contributions, including the comparisons of TheBeems, lucasfreund2-cmd and aaroncaoyiran258. The [version 2 guide](../refinements/README.md) details the tables of j-a-martins and bjquinn and the further improvements at equal maxima and at fixed upper prices. The separate candidate of s-d-h uses different transition rules. It is discussed in Section 12 and is outside the certified interval here.

The [OpenAI first-passage library](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1) and [entropy tensorization by Scott Armstrong and Ahmed Bou-Rabee](https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/AhlbergHoffman/Strict/Improvement/Obligations/EntropyTensorization.lean) are used through compatibility ports. Their notices and [licenses](../kernel/eden-lower-kernel/source/LICENSE-FPP-Geodesics) are preserved alongside the [OpenAI license](../kernel/eden-lower-kernel/source/src/lean/LICENSE).

Anton Standrik chose the problem and directed the project. Codex developed the comparisons, proofs, checks and manuscript. OpenResearch contributed to searches, experiments, a separate assembly of the first proof and mathematical checks. The paper is on the alphaXiv AI Track.
