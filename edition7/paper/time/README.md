# The revised interval on a common event in distance and time

The root of this addendum is [RimTime7](src/RimTime7.lean), theorem `V7Front.revised`. The proof specializes the arbitrary-rate theorem `V7Front.shared` to the certified bounds in `EdenArticle7.joint_rim`. Both limits in L¹, both almost sure time limits and both spatial speeds refer to a single law. For each 0 < δ ≤ 1, a single measurable event of probability at least 1 − δ controls every positive integer distance and every nonnegative real time. Only the frontier over all heights admits the full initial-segment interpretation.

[An independent statement](src/RimRead7.lean) writes both reachable sets with their walks and uses explicit suprema. `V7TimeRead.exact_reading` checks the resulting type. This addendum uses the lower endpoint of Theorem 1 and the upper endpoint of Section 18.2. Tables 4, 5 and 7 of the manuscript still use both rates of Theorem 1.

## Reproduction

Complete the main `ArticleRim7` replay in `JOINT`. Use the same `EDEN_LEAN_BIN` and `EDEN_PROJECT` as for that build. Set `TIME_WORK` to a separate new directory with an existing parent and run from this directory.

~~~sh
python3.12 -IB -S verify_time.py "$JOINT" "$TIME_WORK" --portable
python3.12 -IB -S verify_time.py "$JOINT" "$TIME_WORK" --portable --check
~~~

For a pinned binary build omit `--portable` and supply `EDEN_PREBUILT` from the main instructions. The first command checks the input tree and all build outputs. It compiles the six shared structural modules and the two files above, reads the 32 axiom reports, and runs the stock `leanchecker -v` on these eight modules **relative to their imports**. The checker outputs those eight distinct targets in reverse order in Lean 4.33.1. The tests change the rates and their reciprocals, the point and line, the frontiers and the probability threshold. The ten expected type errors are read against independent `#check` outputs. Every transposition of two expected types must be detected. These errors occur in a separate test file.

The second command verifies the output record without recompiling. The eight additional modules are checked relative to the completed parent graph. The script verifies the exact parent replay, all 5,723 parent object files, the source manifest, and the current toolchain. The reference layout is recognized only by the pinned, byte-identical object set with its own fresh replay.
