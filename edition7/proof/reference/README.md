# Verification evidence

Use `python3.12 -IB -S verify.py reference` from the parent directory to check the stored evidence with Python. Run the separate Lean commands in the [verification guide](../README.md) for a new proof check.

## Different questions have different records

| Record | Interpretation |
|---|---|
| [Default plan](../inputs.json), [module records](modules.json) and [logs](logs.json) | Each compilation has a source, flags, imported records, outputs and axiom reports. Ticket digests identify the original receipts. Machine-specific working paths are omitted. |
| [Object inventory](objects.json) and [runtime](runtime.json) | All 5,723 outputs of the current 5,707-module closure. The reference image assembled already-compiled objects. It combines verified imports and new modules. |
| [Current replay](current/replay.json) | One stock `leanchecker -v --fresh ArticleRim7` on that exact assembled image. This is distinct from recompiling every module from Lean source. |
| [Upper replay](upper/replay.json) | Separate, fresh `UpperRim7` on 2,384 modules. The validator matches every object to the current closure. |
| [First pair](first-build.json) | Historical clean build of 6,443 sources and 6,459 outputs with 137 fresh groups and 621 groups checked relative to imports. The [reader](../variants/first/history.py) verifies their union and order. There is no claim of a single fresh `ArticleV7` replay. |
| [Expected types](Expected7.log), [actual statements](Assert7.log), [direct equality](ExprAudit.log) | Independent elaboration without the large witnesses, direct application and comparison of the environment entries. |
| [Model](Meaning.log), [boundaries](EdgeWitness.log) | Six checks of the probabilistic interpretation and five checks of indices, required lengths and payments. |
| [Negative controls](mutations.csv) | Diagnostics must occur at the expected applications and give the expected and actual types. The errors in `Fixture7.log` and `Altered7.log` are intentional. |
| [Graph summary](graph.json) and [trace](proof.tsv.gz) | The uncompressed tab-separated data are extracted from Lean. Direct references in bodies and types are labeled separately. The validator also checks the paths to 17 lower sectors, 2,486 upper triples, 515 products, and the model. |
| [Result closures](declarations.csv), [module incidence](modules.csv) | The 14 principal statements use different subsets of the numerical and analytic proofs. |
| [Module occurrences](origins.tsv), [resolved references](providers.csv) | The first registered owner is not always imported. For 37 edges the consumer sees an identical equation lemma in its own module or an import. The three distinct proof bodies under repeated `eq_def` names lie outside the trace. |

There are five pinned numeral readers. The compiler requested 9,450 axiom reports in the current graph, counting repeats. In the historical first-pair compilation only, `X7Codes` used asynchronous elaboration. Its result has a distinct object hash. The reference reader verifies that historical flag at its original issuance. The current image and the normal build path use `-DElab.async=false` for that file.

The default graph has 3,035 shared base modules, 251 earlier right-hand checks, 16 checks from the reduced construction, the 2,384-module upper closure, the joint implication and 20 final modules. Where earlier compiler tickets differ for a shared import, the validation compares source, flags, and all output bytes. No recorded pass on another witness is accepted as a proof of a changed numerical claim.

Recorded process seconds use monotonic elapsed time. Start and stop fields use UTC. A pause or system sleep may affect these clocks differently. Neither the sum of CPU times across separate jobs nor a difference between clocks is an end-to-end duration. Timings depend on the machine.

## Single-root timings

The [two timing records](timings.json) bind each pause to the SHA-256 of its own start file. The stock checker ran on an independent copy of the compiled objects. Read the UTC start, interruption, continuation and finish separately from CPU time and monotonic elapsed time. Timings include only the checker process. The earlier first-pair replay has separate grouped records.

| Root | UTC stop during replay | UTC continuation | Pause from UTC, s | Monotonic, s | CPU, s | Peak RSS, GiB |
|---|---|---|---:|---:|---:|---:|
| `ArticleRim7` | 2026-12-30 11:08:19.657727 | 2026-12-30 12:08:55.657354 | 3,636.000 | 62,077.246 | 56,033.062 | 7.223 |
| `UpperRim7` | 2026-12-28 15:53:46.173 | 2026-12-28 17:14:16.812 | 4,830.639 | 18,752.952 | 16,257.580 | 4.066 |
