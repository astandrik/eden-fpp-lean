# Reading the dependency map

Open `eden-fpp-v7-map.html` from the release in a modern browser with support for `DecompressionStream`. The map works offline. Its source data are compressed into the page. Opening the page requires more memory than the file size suggests. To regenerate it from the proof directory, choose a new output name.

~~~sh
python3.12 -IB -S viewer/build_map.py ../eden-v7-reader.html
~~~

The header shows the exact endpoints in §18.2. Choose English or Russian, search by fully qualified name, or select a finite check by its gap and two mask indices. The start page is `EdenArticle7.joint_rim`. Its three direct proof references lead to the joint implication and the two concrete comparisons. Try `EdenDistance.uniform_theorem` for a result that does not use either large numerical certificate.

* The **lower** selector covers 254 matrices and 257 oriented cases. The two choices at an equal-height tie are shown when required. The result links to the actual sector, matrix proof, original right-hand check, repaired comparison and billing check. Their roles differ.
* The **upper** selector covers all 2,486 physical triples. The projected check uses a shared class, so multiple triples can lead to one of 503 proofs. The class key and shared sign proof are distinct links.
* **Proof bodies only** follows value edges (`V`) and edges used in both value and type (`B`). Clear it to include type-only (`T`) and structural (`S`) references. This is syntactic reachability in Lean. It cannot by itself establish logical necessity.
* The 76 roots include individual diagnostics. A path can start at a root other than the joint theorem. [The 14 result rows](../reference/declarations.csv) give the value closures separately, including all local auxiliary declarations. The theorem count excludes definitions.
* A source location is relative to the **reconstructed** default tree. Some sources have distribution notices or are supplied as recipes. Only selected, licensed or project-owned files are embedded. The reader reports the first registered owner of a name. [Duplicate equation names](../reference/providers.csv) supply the occurrence visible to a particular importer.

The graph excludes external libraries. The independent article checks and `V7Front.revised` live outside the article root. The latter appears in the PDF supplement under `time/src/`.
