# A supplemental upper certificate for Eden FPP on the square lattice

For independent Exp(1) weights on undirected nearest-neighbour edges, the new result is

$$
\mu(e_1) \le \frac{1739813255}{4000000043}
=0.43495330907425192745\ldots
$$

[Improved.lean](Improved.lean) names this theorem **Tight.upper**. Its type has no hypotheses about the comparison graph, its prices, or convergence. [ImprovedAudit.lean](ImprovedAudit.lean) checks the literal statements and prints their axiom dependencies. [The Lean output](results/ImprovedAudit.log) and [the closure report](results/checked.json) record the local verification. This addition leaves the v1 sources, prices, moves, and certificates unchanged. It addresses the upper endpoint only.

## Replay

First use the [public v1 release asset](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v1/eden-paper-kernel.zip), SHA256 **818268082e77ecd3358d7914abaa2cac369fd93310618dfeab88fefda149fb20**. Follow its [guide](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v1) with Python 3.12, Lean and leanc 4.33.1 and the nine pinned dependencies. Complete the full replay in the extracted v1 directory and keep the resulting objects. The v1 audit and sample modes alone cannot supply them.

~~~sh
python3.12 -I -B verify.py full --jobs 1 --builders 2
~~~

Keep EDEN_LEAN_BIN and EDEN_PROJECT set to the absolute paths used by v1. Run the following in the extracted supplement with a new scratch directory outside both inputs. All new object files go directly into that directory. The supplied paths are examples.

~~~sh
python3.12 -I -B replay.py --kit /absolute/eden-paper-kernel \
  --work /absolute/upper-check --mode full
~~~

- **bind** checks the public manifest, toolchain, pins and the existing 1,803 local object bindings. It performs no new proof.
- **smoke** also checks the analytic transfer, negative controls and packets 0, 245 and 820, a total of 23 blocks. It does not derive the endpoint.
- **full** checks all 821 packets with one worker, verifies the complete range, checks the exact endpoint and walks the local declarations used by the proof. A successful smoke run can be continued in the same scratch directory if its input signatures match. A fresh directory gives a clean replay.
- The optional **--objects** argument accepts a separate v1 root containing the full replay when the public tree is stored separately. Its checked numerical inputs and source hashes must match the public tree.

The [recorded run](results/summary.json) used one or two workers for the supplemental packet tests. The main packet queue took about one hour on arm64 macOS, including pauses for side checks. The final proof-dependency traversal took another seven minutes. Peak RSS was 3.55 GB for a packet and 7.55 GB for the traversal. A single-worker replay can take longer. The underlying v1 build time is separate. The formal result was built using prior compiled objects. A separate smoke run on the independent v1 replay reproduced all thirteen selected new objects byte for byte.

The proof is checked locally. Neither the hashes nor the diagnostic C++ observations described below act as proof hypotheses. For an independent check, start with a clean v1 build and a fresh supplement workspace. Local receipts are intended to detect drift and support reproducibility. They cannot authenticate untrusted compiled objects by themselves.

## The new inequality

Let $S=10^9$, $B=434953314$ and $W_i$ be the original integer price at one word and mask. At each row, let $r_{ij}$ count the physical arrows in group $j$, let $b_{ij}$ mark an advance, and let $W'_{ij}$ be the destination price with its transformed mask. Write

$$
a_i=\sum_j r_{ij}b_{ij},\qquad
s_i=\sum_j r_{ij}(W_i-W'_{ij}+B b_{ij})-S .
$$

The additional test is $4s_i\ge43+a_i$. Equivalently, with $Q=4S+43$ and $K=4B-1$,

$$
Q+\sum_j r_{ij}(4W'_{ij}-K b_{ij}-4W_i)\le0 .
$$

This counts every advance with its actual multiplicity. The old non-strict test alone does not entail the new one. [SlackOps.lean](SlackOps.lean) reuses the packed total for the original table. [SlackSound.lean](SlackSound.lean) proves extraction of the two 40-bit fields before multiplication, all required lane bounds, the marked rate sum, and the signed price inequality. The proof covers all 13,448,351 words and their eight masks, with 1,183 real words in the final block.

[Recover.lean](Recover.lean) is a term elaborator. It requires the original explicit existential with the exact named literal for that block. It takes the existing proof term for the conjunction of membership and acceptance, then Lean checks that term at the witness-specific type. Each fresh inequality is discharged by kernel reduction on that same literal. [SharpUpper.lean](SharpUpper.lean) combines the old membership and geometric facts with the new inequality. The adapted analytic modules [Scaled.lean](Scaled.lean) and [ScaledLink.lean](ScaledLink.lean) use $4W$, the unit $Q$, and the credit $K$. Their sources are reconstructed from the pinned v1 mathematics and compared to the included copies. The plane, reflection and limit arguments are unchanged.

The checked local closure of Tight.upper contains 94,370 declarations and 1,387,699 references in 2,616 modules. Every one of the 6,567 blocks was checked for the exact same numerical constant in the old route, original acceptance and supplementary inequality. The full mode writes the local graph to upper.tsv and its summary to checked.json. The proof does not depend on the previous endpoint theorem, the separate regeneration argument or the lower certificate.

The test suite rejects a substitution of a different literal and verifies that a zero packet fails. The kernel also checks that increasing $Q$ by one fails on a real row. [Affine.lean](Affine.lean) verifies two exact pairs $(a_i,s_i)=(1,11),(13,14)$ on words 10,409,777 and 0, both at mask 0. For the family that keeps the potential up to positive scaling and constant translation, normalize its coefficient to one. Any unit $S+r>0$ and credit $B-q$ obeying the row inequalities must satisfy $r+q\le11$ and $r+13q\le14$. These force

$$
\frac{B-q}{S+r}\ \ge\ \frac{1739813255}{4000000043}.
$$

The supplemental certificate attains equality with $q=1/4,\ r=43/4$. The optimality claim is confined to this affine family on the fixed table.

## Provenance and scope

The [four-advance regeneration argument in PR 540](https://github.com/lefttosolve-bio/left-to-solve-biology/blob/816d13a4e83c2ff54a2b30a72e9d01e4991f4e63/notes/eden-fpp-time-constant-z2/j-a-martins-1.md#four-advance-regeneration-in-the-13-residue-comparison) motivated the search for exploitable slack. [Regeneration.lean](Regeneration.lean) separately checks the stage arithmetic and the conditional averaging argument. Its return-probability, block and paired-price hypotheses are explicit. An independent numerical inspection of the original data also found the four claimed hazard maxima and seed return. Neither this inspection nor the conditional regeneration result is used to prove Tight.upper. The new direct inequality gives a strictly smaller endpoint, as checked by Tight.upper_540. No conclusion about a lower bound for the true time constant follows from this policy alone.

The analytical adaptations build on the [v1 source](https://github.com/astandrik/eden-fpp-lean/tree/eden-kernel-v1/kernel/source). Upstream references, licenses, and the original model and data are retained in the required v1 release. Development and verification were AI-assisted using Codex.
