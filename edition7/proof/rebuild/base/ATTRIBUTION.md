# Eden v5 upper reconstruction and credits

This directory is the distributor's source recipe for the upper certificate. The original Lean files in [s-d-h's axial-fpp-lean v1.0.0](https://github.com/s-d-h/axial-fpp-lean/releases/tag/v1.0.0) must be supplied separately by the reader. Keep the exact [axial-fpp-proof.zip](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip), SHA-256 `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. The archive contains 146 members. The recipe reads only 89 named Lean texts, each with a separate SHA-256. It executes no upstream code, makes no network requests and installs no packages. The source ZIP and the local assembled tree stay outside this distribution.

Run from the release root with Python 3.12 and the standard library. The parent of the output directory must already exist. Use an absent or empty output directory disjoint from the payload tree.

~~~sh
python3.12 -IB rebuild/reconstruct.py \
  --axial /absolute/path/to/axial-fpp-proof.zip \
  --src src --out local-src
~~~

Omit `--src src` to produce just the 100 recipe outputs in an empty directory. [metadata.json](metadata.json) identifies their upstream member, arrangement, byte count and exact SHA-256. [exclude.txt](exclude.txt) enumerates these files. [edits.json](edits.json) consists of references to character spans in a locally computed source, interleaved with the new text of adaptations. There is no general-purpose patch executor. Two explicit markers expand into numerical matrices and linear evaluators. [witness.json](witness.json) contains the eight signed shift numerators and 2,215 signed transfers for the new numerical witness.

The 100 outputs include 20 modules with original names, 69 modules from the renamed numerical branch and 11 local adaptations of shared definitions. Of the 20 with original names, 19 are unchanged. PaperStatement carries the earlier #839 proposition for compatibility. Match839 and Semantics are used for the identification of the two limits. The current endpoint is in MoreAxial and Result897. The suffix 897 identifies the arithmetic scheme. It does not identify the current numerical data.

The algorithm keeps the original convolution, site blocks and the two base skew arrays. It computes the label-mass correction in raw coordinates with integer arithmetic and creates every direct linear row again. Each old and new coefficient enters through checked source text or the new numerical input. The reconstruction step validates file identities. Acceptance of the mathematical result requires the separate Lean proof checks.

### Provenance

- [s-d-h, PR 735](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/735), revision `c479875505468193d0695607f0fe925fb046a0c0`, introduced the marked row process, message operators, starting matrices, cancellation and support arguments and signed packing. The separately supplied proof ZIP contains the original Lean implementation and the static passage-time comparison. This package does not assert a redistribution license for that archive or the reconstructed copies.
- mrcoven94 developed the mass corrections in [PR 839](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/839), [PR 854](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/854), [PR 897](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/897) and subsequent revisions through [PR 1014](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1014).
- lettuceclashroyale-dev supplied the shifts and transfers for Left to Solve candidate **12926**, revision `080b1a4ed69f8b1188de5890f33208090f38f597`. The SHA-256 of the recorded input program is `b0bcdef1981463f718f689ec3f0ae1110fa63c9ea22d53a685cafc3ff7cde433`. The submission credits OpenAI Codex. Only numerical data are carried here. No part of that Python verifier runs in the source assembly.
- Anton Standrik directed the Eden investigation. The local translation, arithmetic proof adaptations, reuse of scalar computations, rechecking machinery and packaging build on the [Eden v4 release](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v4), with assistance from Codex. Original credits remain applicable.

### Licensed ports

The following five files are distributed with this project's Lean payload. Both license texts accompany them. Their original notices are preserved. The license texts concern these particular works and do not confer rights in the separately obtained s-d-h proof.

1. **AxialSource.lean** is the compatibility port of [OpenAI's first-passage files](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1). It combines selected modules in dependency order, inlines project imports and uses a compatible Mathlib import. The existing file header already identifies the modification. It is copied byte for byte. See the [OpenAI Apache 2.0 license](licenses/OpenAI-Apache-2.0).
2. **EntropyTensorization.lean**, **EntropyTensorizationAux.lean**, **EntropyTensorizationAuxBasic.lean** and **EntropyTensorizationAuxProduct.lean** in `AhlbergHoffman/Strict/Improvement/Obligations/` carry the original copyright of Scott Armstrong and Ahmed Bou-Rabee. They are the Eden compatibility port of the [FPP-Geodesics proof](https://github.com/nitromannitol/FPP-Geodesics/tree/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/AhlbergHoffman/Strict/Improvement/Obligations). Relative to the v4 foundation, only EntropyTensorizationAuxBasic changes its Lean content. It replaces the Mathlib.Tactic umbrella import with FieldSimp, Linarith, Positivity, Ring and SimpRw. The other three build inputs are unchanged from that foundation. See the [FPP-Geodesics Apache 2.0 license](licenses/FPP-Geodesics-Apache-2.0).

For each of those four files the release payload has exactly one additional line at the start.

~~~lean
-- Eden FPP. Modified compatibility port for Lean 4.33.1. See rebuild/ATTRIBUTION.md.
~~~

The local assembly checks the released hash and the exact notice, removes only this packaging line **from the local build copy**, and checks the resulting source hash against the build snapshot. It leaves all original copyright, author and licensing lines intact. The marked copies in the distribution are never edited. Both hashes are in the `licensed_ports` entries. Keep this attribution, the marked files and the license texts together in any redistribution of the payload.

### Verification boundary

The pinned recipe requires the 100 reconstructed outputs and both license files. The optional `--src` tree must contain only Lean source files and real directories. Generated path collisions, symbolic links and unrelated compiled files are rejected. The recipe accepts additional project modules because the closed project inventory is checked by the enclosing release. Check that inventory and its independent build hashes separately. No proof term, compiler log or cached object is accepted as an input to this source reconstruction.
