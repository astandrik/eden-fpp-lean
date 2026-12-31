# Rebuilding the seventh edition

This proof distribution contains text recipes for the portions derived from [s-d-h’s axial-fpp-lean, v1.0.0](https://github.com/s-d-h/axial-fpp-lean/releases/tag/v1.0.0). Supply the separate [axial-fpp-proof.zip](https://github.com/s-d-h/axial-fpp-lean/releases/download/v1.0.0/axial-fpp-proof.zip). The expected size is 433,407 bytes. The required SHA-256 is `99ec25cb36bb24d15f97fa5b8b8565ee21d22287fc4ea0c4a1233af94c4661f7`. The ZIP is read locally as data. No program from that ZIP runs.

From the parent of this folder, first choose a new output directory and the path to the separate ZIP. The [driver](../verify.py) uses the following command.

~~~sh
python3.12 -IB -S verify.py prepare --work "$WORK" --axial "$AXIAL_ZIP"
~~~

## Source trail

1. The [earlier recipe](base/reconstruct.py) is pinned by its SHA-256. It reads 89 named Lean texts from the original 146-member archive, checking the individual hashes. It builds a basis of 100 texts in memory. The [v5 notice](base/ATTRIBUTION.md) records the original derivation, including name changes and the replacement of finite data. Counts and commands there describe that earlier edition.
2. [assemble.py](assemble.py) derives two possible variants of each basis text. Prefix `@` denotes the namespace and import changes for the 1184 scheme. Prefix `%` applies the changes for the 1329 scheme to that variant, including the current speed numerator. The seventh-edition [recipes](changes.json) use basis texts and `%` spans. An unprefixed name refers to the earlier basis. Each triple selects a half-open span of Unicode characters. Strings between triples give the additional text. The recipe language permits no execution.
3. These recipes yield 185 source files for the first pair. There are 52 with basis spans only, 15 with `%` spans only and 118 using both. A per-file index is in [ORIGINS.md](ORIGINS.md). The [revision spans](REVISIONS.md) then change exactly 30 of these 185 outputs for the current and upper-only variants. The standalone input [revisions.json](revisions.json) stores replacement text and references by character offsets.
4. The remaining 5,522 files of the default tree come from [src](../src). The four EntropyTensorization files carry a distribution notice at the beginning. The reader validates the notice and removes only that line from each compilation copy. Original license headers stay intact.
5. The [default manifest](../inputs.json) describes 5,707 modules. The [first pair](../variants/first/inputs.json) uses 6,443 modules and selects 1,963 changed or additional files from a separate directory. The [upper subset](../variants/upper/inputs.json) selects 2,384 modules from the default tree. Each manifest fixes source bytes, hashes, imports, compilation flags, output extensions and requested axiom checks.

## Acknowledgments

The marked-row construction and substantial parts of the upper proof originate with s-d-h. See the [scientific credits](../SOURCES.md) and the [historical notice](base/ATTRIBUTION.md). The text recipes preserve the attribution of the original work and do not grant rights in third-party sources.

The compatibility port of [openai/math](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1) includes the [OpenAI license](base/licenses/OpenAI-Apache-2.0). The port of the entropy tensorization files from [FPP-Geodesics](https://github.com/nitromannitol/FPP-Geodesics/tree/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd) includes its [license](base/licenses/FPP-Geodesics-Apache-2.0). Their notices apply to the respective material. Read the source comments for changes to the original Lean code.
