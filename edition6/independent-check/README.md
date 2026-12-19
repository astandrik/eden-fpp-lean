# Exact upper-bound checks for the Eden time constant

This is a local reproducibility supplement. The model is first-passage percolation with independent unit-rate exponential weights on undirected nearest-neighbor edges of the square lattice. The bound concerns the limiting time per unit distance to an axial point.

The original arithmetic witness is due to [s-d-h in PR 1184](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1184), frozen at [44683b45e54f364924a109173fddf13a7e4244c9](https://github.com/s-d-h/left-to-solve-biology/tree/44683b45e54f364924a109173fddf13a7e4244c9/evidence/eden-fpp-time-constant-z2/s-d-h-3). The JSON file data/integer.json is the decoded, key-sorted upper payload. Its SHA-256 is 77edb81c5dcd151acbc9c325c00e34204738d5c6e559acf523a7455c443a8dee. The value of its floating-point metadata field plays no part in the verification. Only the integer witness and its provenance are required. The submitted Python checker is neither included nor run. The optional src/read_witness.py extraction entry point refers to the separate original snapshot and need not be invoked.

The comparison produces

\[
  \mu(e_1) \le \frac{10^{17}}{244506386786418781} < 0.408987271516 .
\]

The files in this supplement check finite integer inequalities. Their use for the infinite-plane model also requires the geometric and probabilistic comparison. This program does not run Lean. The physical comparison and status of its formalization are identified separately in the main materials.

## Revision 2

Each foreign-function call now passes an array view created with
ctypes.from_buffer. The resulting view pins its owner's storage. The
zero-bond pass also keeps the zero right correction in a named array.
This fixes a lifetime bug in an earlier diagnostic build. The replay
includes buffer-liveness and resize controls and compares two calculations
of the affected (6,7,1) block under forced garbage collection. No earlier
acceptance receipt bypasses a new numerical calculation.

## Reproduce

Extract to a new directory. Run all commands from the extracted root where replay.py is located. Use CPython 3.12 and a C++20 compiler with signed 128-bit arithmetic on a little-endian host. Allow 2 GB of free disk space for scratch files. This version uses the Python standard library, no network and no package installs. It compiles three local libraries as shared objects with a .dylib suffix. Use a directory that permits loading newly compiled shared libraries.

~~~sh
python3.12 -IB -S replay.py verify
python3.12 -IB -S replay.py full
python3.12 -IB -S replay.py inspect
~~~

The first command checks the shipped files only. The second performs new calculations in a single numerical process at a time. This exhaustive calculation is intentionally separate from any time-limited submission check. The third verifies the saved outputs from that full calculation. Logs are under logs/. If a clean run is interrupted, keep that directory for diagnosis and start in a fresh copy. File identities of compiled libraries are recorded within each run; comparisons across hosts use the portable numerical fields instead.

## Checks and limits

1. The program first mutates one shift in memory. It requires failure of the prescribed sign and independently verifies the corresponding NN pair (1668,1266) at gap 0 and masks (8,8). It runs a small control sweep in a new process with the unaltered data.
2. The original 11-mask calculation covers 2,486 blocks, 74,969,136 raw coefficients and 11,732,599,498,334 indexed profile pairs including coincident representations. See NUMERICAL.md for the directed integer comparison, packing, donor and receiver corrections, scope and overflow bounds. Exact price reconstruction, direct spot calculations and all interval checks use integer arithmetic.
3. A second sweep forms the exact coefficients again. It sets the three auxiliary bond arrays M0, ML and MR to zero, keeping the walk, operators, shifts and both rim commutators unchanged. It verifies every local sign at the same speed. The changes affect the direct matrix only at gaps up to 2 and remove both outer correction terms throughout.
4. The replay reconstructs 171 common lower matrices from 2,031 nontrivial blocks of the second sweep, checks the remaining 455 raw blocks, and verifies every active projection and the 1,666 signed auxiliary vectors. See methods.md. The grouping and assignment data need no trust about how they were found. The program verifies coverage, all numerical inequalities and the identities of the rebuilt matrices.

Expected counts and portable digests from the first local calculation are in expected/. The files under data/classes/ are auxiliary integer witnesses. No table of precomputed signs, compiled object, private task log, user account data or prior run directory is supplied as an input.

## Provenance

Anton Standrik directed this investigation. OpenAI Codex developed the independent checks and the simplification that removes the extra bond terms. The diagnostic observations by [mettavector](https://lefttosolve.com/api/desk/board?problem=eden-fpp-time-constant-z2&since=14807) motivated a separate integer-only treatment of signs. The original witness and its stated antecedents remain credited to the respective authors. These are internal reproducibility checks and carry no claim about external peer review.
