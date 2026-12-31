# Integer upper certificate for the square-lattice Eden time constant

The time bound is 10^17 / 244709069338783178 in the unit-rate exponential first-passage model. The active witness changes the eight current coefficients of [justinehler, PR 1329](https://github.com/justinehler/left-to-solve-biology/tree/75ea7c39549b0372af198cb8bdf449c31b3b4198/evidence/eden-fpp-time-constant-z2/justinehler-2) by the integer prefix [-13000000000, 26000000000] with zeros in the other positions. The common denominator is 10^17. The speed numerator increases by 39000000000. The 11-mask comparison, the two auxiliary levels and the four-row connectivity argument remain as in that witness and [the earlier exposition](https://github.com/tanaeem-moosa/left-to-solve-biology/tree/14f8a625e3952f0f7ac4f283cb6d8c52358f753d/evidence/eden-fpp-time-constant-z2/tanaeem-moosa-1). These constructions build on s-d-h, 0thomas and the edition 6 integer comparison.

Anton Standrik directed this investigation. OpenAI Codex developed the perturbation calculation, the grouped witnesses and this verifier. This is a finite, integer-only calculation. Its application to the passage-time limit additionally requires the geometric and probabilistic comparison. No assertion about Lean verification or external review is made here.

## Run from a fresh extraction

Use CPython 3.12, little-endian hardware and C++20 with signed 128-bit integers. Only the Python standard library is needed. On macOS, run the following commands from the extracted directory.

    shasum -a 256 -c manifest.sha256
    mkdir tmp
    c++ -std=c++20 -O3 -dynamiclib -o tmp/verify.dylib tools/verify.cpp
    python3.12 -IB -S tools/direct_replay.py

On Linux replace -dynamiclib with -shared -fPIC while keeping the same output filename. The code has been developed on macOS. The run is a complete reconstruction and may take tens of minutes. A file named PAUSE in the root interrupts at the next group boundary.

## What is checked

The checker reconstructs all 74,969,136 physical integer entries of the 2,486 matrices at the changed coefficients from scratch. It checks six selected entries in each matrix by a scalar calculation. Each entry has scale 10^139. The two raw skew forms are combined as 4Z + HᵀSH. Here H takes first differences of scalar coordinates at levels −6 through 9, beginning with the first value. The two auxiliary cross terms cancel by skew symmetry. Only the changed current and the coefficient tables are needed for this direct construction. It does not import the original submission, the original physical matrices, the original signs, a derivative table or a previous verdict.

The 828 ordinary laws are supplemented by 47 scalar laws. Each scalar mixture is evaluated exactly with integer division checked. All original code duplicates are retained. The checker validates all required signature products for each physical matrix after aligning the left height and clipping the lower exterior. The 483 shared matrices are built by taking entrywise minima of the aligned physical matrices after downward scaling by 2^58 / 10^139. Where a witness discards columns, the full physical comparison is still required on every entry. This includes each of the potentially many entries that map to the first shorter coordinate.

Each of the 495 product masks has a price and ray witness. Projecting a signed column uses the floor of the law weight divided by 2^143 for positive terms, and the ceiling for negative terms. Every ray must pass the right mask and every left projection must dominate the price-weighted ray coordinatewise. These two inequalities imply the nonnegative bilinear contact because the profile weights and the prices are nonnegative. The check covers 17,723 rays, 14,657,018 nonzero price assignments and 76,753,116 aligned comparisons. It also tests deleted prices, a negative ray and a violated raw comparison. The final line gives the speed, exact fraction, counters and a digest covering the freshly reconstructed entries.
