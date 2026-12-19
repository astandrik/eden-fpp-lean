# Source reconstruction and notices

The v6 command is `python3.12 -IB -S verify.py prepare --axial "$AXIAL_ZIP" --work "$WORK"` from the directory containing [verify.py](../verify.py). Supply a separate unmodified [axial-fpp-proof.zip, v1.0.0](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip) from [s-d-h](https://github.com/s-d-h/axial-fpp-lean/releases/tag/v1.0.0). Its 433407 bytes have SHA-256 `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. No program from that archive is run.

## What is reconstructed

[assemble.py](assemble.py) first checks the original input bytes and the helper used by the [fifth edition](https://github.com/astandrik/eden-fpp-lean/releases/tag/eden-kernel-v5). The older recipe recovers 100 source texts in memory. These are an intermediate dictionary. A second set of keys prefixed by `@` denotes a change of namespaces and import prefixes specified by the function `adapt`. Neither set is installed as a v6 source tree.

[changes.json](changes.json) records, for each of 148 outputs, the ordered concatenation of new literal material with slices of the intermediate texts. Each slice gives the source key and two Unicode code-point offsets, with an exclusive upper endpoint. The outputs comprise 21 modules from the earlier family and 127 adapted W6 modules. The reader checks the individual SHA-256 of each result against [inputs.json](../inputs.json). It then checks the other 3427 source files and the full tree of 3575. An input from an earlier edition cannot serve as evidence of a v6 inequality.

The [base notice](base/ATTRIBUTION.md) is the original v5 record for the first transformation. Its commands and counts describe that stage. Use the command at the top of this file to reconstruct v6. See the [list of adaptations](../UPPER-ORIGINS.md) and [scientific credits](../SOURCES.md). The porting procedure preserves the authorship of the original work. A recipe does not grant redistribution rights in third-party materials.

## Source notices

The code ported from [openai/math](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1) and [FPP-Geodesics](https://github.com/nitromannitol/FPP-Geodesics/tree/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd) remains covered by its original notices and the included [OpenAI license](base/licenses/OpenAI-Apache-2.0) and [FPP-Geodesics license](base/licenses/FPP-Geodesics-Apache-2.0). Those notices apply to the respective source material.

The four EntropyTensorization files have an additional distribution line at the top, as explained in the base notice. The reader verifies that line and the file hashes and removes exactly that line in the separate compilation copy. The original copyright and license headers remain. This accounts for the four differences between the distributed bytes in the manifest and the compilation hashes in `inputs.json`. The working tree contains the exact material to use in a local source comparison.
