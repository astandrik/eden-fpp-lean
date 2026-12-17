# Local verification record

**Result.** A clean strict-mode source build, an audit of the statements and proof dependencies, and one complete stock `leanchecker -v --fresh ArticleV5` invocation succeeded. The input plan and toolchain fingerprints were fixed before the clean build. Compilation started with zero local objects. All 585 compilation logs and all 601 output fingerprints match the initial development run. These are internal checks, subject to the Lean kernel and the correspondence of the statement to the intended mathematical model.

## Separate measurements

| Stage | Start UTC | Stop UTC | Elapsed seconds | Child CPU seconds | Largest child RSS (GiB) |
|---|---|---|---:|---:|---:|
| Compile 585 modules | 2026-12-17T08:43:11 | 2026-12-17T09:29:59 | 2807.676 | 5044.706 | 8.267 |
| Audit types and graph | 2026-12-17T09:30:07 | 2026-12-17T09:30:43 | 35.917 | 30.748 | 3.315 |
| Replay ArticleV5 | 2026-12-17T09:30:58 | 2026-12-17T10:27:26 | 3387.194 | 3292.918 | 7.558 |

Times come from the [build report](reference/build.json), [audit](reference/audit/pass.json), [auditor processes](reference/audit/controls.json) and [replay report](reference/replay.json). CPU time sums the relevant Lean processes. Resident memory uses the largest single child maximum from wait4 on macOS. It is not the total memory in use at one instant. The host ran other work during compilation. Input reconstruction, packaging and inspection are outside the timed stages. This is one run on Apple silicon. It supplies no speed comparison between editions.

## What was replayed

The root closure has 585 local modules and 1,499 local import edges. Its direct external imports use 91 distinct library modules. The binary identities and the 91 fingerprints are saved in [runtime.json](reference/runtime.json). The [package manifest](lake-manifest.json) pins nine dependency revisions. The [record set](reference/compilations.json) binds each compilation to its source, flags, predecessor records, outputs and log. A module may produce several files.

The proof source and verification programs match the inputs of the clean run. The [common file list](reference/core-files.json) excludes packaging documentation, the distribution checksums and a later reader-only correction to the offline map generator. The corrected generator counts a packet certificate by exact declaration name, excluding its internal generated proof. This change altered no Lean input, controller, diagnostic, graph or numerical result. The proof ZIP includes the extra record files and explanatory material that became available after replay.

The [start record](reference/start.json) binds the replay to one successful audit, the actual Lean checker, command and compiled tree. The [exit record](reference/stats.json) and [raw output](reference/checker.log) record a zero exit status and the expected root. The driver rechecks the inputs, accepted artifacts and diagnostics after the process exits. The stock checker imports the root and sends the imported environment's declarations to an empty kernel environment for replay. The semantics are in [LeanChecker.lean](https://github.com/leanprover/lean4/blob/819816b2e0a3bf405af45ae5c7af2491d8f5bee6/src/LeanChecker.lean) and [Lean/Replay.lean](https://github.com/leanprover/lean4/blob/819816b2e0a3bf405af45ae5c7af2491d8f5bee6/src/Lean/Replay.lean). The standard code skips unsafe and partial declarations. No local proof relies on a native evaluation axiom or an admitted obligation. This is replay by the same kernel.

## Additional checks

* **Axioms.** 958 reports cover 957 distinct names. `EdenForty.bal01_join` is printed in two modules. Each of the 13 root declarations uses only `propext`, `Classical.choice` and `Quot.sound`. The [root log](reference/logs/ArticleV5.log) contains their literal types.
* **Types.** [ExpectedV5](reference/audit/ExpectedV5.lean) fixes the expected propositions independently of the numerical derivation. [AssertV5](reference/audit/AssertV5.lean) has five positive consumers. [AlteredV5](reference/audit/AlteredV5.lean) intentionally produces 39 type errors. Each diagnostic is bound to its expected change, including the sign, variable and event. The reader rejects all 741 pairwise swaps and eight additional corruptions. The negative-control modules lie outside the proof.
* **Dependencies.** [TraceV5](reference/audit/TraceV5.lean) extracts the local expression graph. The trace has 19,101 declarations from 546 of the 585 modules, and 71,960 direct expression references. Imported modules can contain no traced local constants. The audit checks 24 roots and rejects eight changes that move proof dependencies into types. It verifies coverage of the finite witnesses in the elaborated proof.
* **Downstream application.** [Candidate12926.lean](Candidate12926.lean) was first checked against the fully compiled development tree. Its [separate log](reference/Candidate12926.log) handles the original two decimals exactly. The [gap and exterior examples](reference/G01Examples.log) have three further axiom reports. Both are separate clients outside the 585-module proof.
* **Reading the record.** The archive checksums identify the material as distributed. The direct raw-sign tests, readback of archived logs and reproduction of the source tree address different failure modes. Run the fresh commands in [README.md](README.md) to check the proof locally. The record by itself cannot authenticate the creator of an archive or replace a kernel run.

## SHA-256

| Artifact | Digest |
|---|---|
| Input plan | `65aba9b3caadb69c4a85f7e58b0fdf544ba88d2072c426905eaa6d5b4bde9001` |
| Full set of compiler outputs, canonical JSON digest | `1848fa18480affbd38b0c32b250b0a747d61e6c65700c55367d0066cb518692a` |
| Build | `df1e8d67bd226c2e699e1bbdc21767e62b767315279f976574bb53b8ff044ed6` |
| Audit | `1c21058b32d1c6d569610909c14606de17952d557317769f2ee63a16341dfc86` |
| ArticleV5.log | `ee0483695f3251b29552abfce11123f40aa86ee0ceac830041a6636e8820146b` |
| Replay | `ab528d0f3f094978f271062f74b82fa58531f92aec58263e1348793706b58c6f` |
| Expression graph | `39d1145e84eecff84b387d4f1ed83b9244636edade0153eb929de7ec711f0684` |
| Offline map | `3c58237e6daa18dff5d08b07f26c72d97e2802318b4a5b37c75b81320b74f512` |
