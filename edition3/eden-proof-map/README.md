# Offline dependency graph of the three Eden FPP theorems

Open eden-proof-map.html from [the graph download](https://github.com/astandrik/eden-fpp-lean/releases/download/eden-kernel-v3/eden-proof-map.zip) in a browser. It contains the graph and 1,795 source modules. The reader makes no network requests. Start at `EdenWalk.version_three`, choose a result or search by name. Selecting a price block shows a path to the block proof, its arithmetic, the common routing index, the input words and the prices. The table contains 6,567 blocks indexed from 0 through 6,566.

The edge list (edges.tsv in that download) contains 144,371 declarations from 4,814 modules and 2,768,822 direct references. The tab-separated fields are owning module, declaration kind, full name and then zero or more locally referenced names. Edges include both type and term references. The file is sorted by declaration name and each row's references are sorted. Its SHA-256 must match the canonical digest in [graph.json](graph.json). Library declarations outside the finite project module list are excluded. Replaying the Lean proof is a separate check.

The uppercase names TPrice and Bundle refer to generated numerical inputs. The separate base and refinement releases provide those data and supporting modules. The declaration for the exactly evaluated example row, `Witness5064.slack`, is checked separately. Finding the least slack by an external scan is outside the proof of the row inequality.

## Rebuild

After the full verification in the [release guide](https://github.com/astandrik/eden-fpp-lean/blob/eden-kernel-v3/edition3/README.md), use the included scripts. The paper directory must contain the verified lean/work/result.json and lean/work/graph/edges.tsv files.

~~~sh
python3.12 -IB make_reader.py /absolute/path/to/eden-fpp-v3/lean "$EDEN_FINITE" "$EDEN_AUDIT" rebuilt.html
~~~

The reader builder uses only the Python standard library. It checks the canonical digest, the 32,835 block paths and source hashes, including selection of the six-window proof in the combined environment. The optional Node smoke test executes the generated script with a small DOM fixture. Use it on the verified local build only.

~~~sh
node --max-old-space-size=2304 test-reader.js rebuilt.html
~~~

Verification of the graph and verification of the stochastic model address different questions. The direct, separate transcription of the model is in `Independent.lean` in the paper supplement. Its proof applies the root theorem and therefore lies outside that theorem's dependency set.
