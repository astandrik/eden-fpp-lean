# Upper projection checks

From `proof`, use CPython 3.12 with its standard library.

~~~sh
python3.12 -IB -S controls/projection.py src
python3.12 -IB -S controls/projection.py src --graph reference/audit/proof.tsv
~~~

The first command reads 764 Lean sources. It follows the 171 class proofs from `Signed1184.Route.all_classes` to each actual `decide +kernel` test. It checks the splits of the 828 catalogue rows, the 159 column indices, the ray counts and all interval joins. The expected 3,724 terminal proofs comprise 490 ray intervals and 3,234 column intervals. Empty ray ranges still have a proof. Splitting a class into several row ranges repeats the column indices. These counts measure proof coverage, independently of the arithmetic inside a test.

The optional graph must come from the same build. Every terminal theorem must have the expected Lean module and a path from both `EdenSix.upper` and `Signed1184.Route.all_classes` using edges tagged `B` or `V`. Type-only and structural edges are ignored. The source-only command makes no graph claim.

Both modes reject eight in-memory changes to branch references while preserving the terminal statements. Graph mode also rejects relabelling all incoming edges to one genuine leaf as type-only or as structural. The tool restores the original inputs in memory and repeats the positive checks. It does not compile Lean or evaluate any numerical inequality.
