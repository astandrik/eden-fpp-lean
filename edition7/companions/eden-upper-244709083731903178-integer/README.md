# Upper certificate with axial and rim current changes

This packet concerns the undirected square lattice with independent mean-one exponential edge times. Its proposed time bound is 10^17 / 244709083731903178. At twelve digits after the decimal point, the fraction lies strictly between 408648499986/10^12 and 408648499987/10^12. The finite signs and the geometric comparison play separate roles.

The original integer input from [justinehler, PR 1329](https://github.com/justinehler/left-to-solve-biology/tree/75ea7c39549b0372af198cb8bdf449c31b3b4198/evidence/eden-fpp-time-constant-z2/justinehler-2) is in data/legacy.json. Its SHA-256 is d9b92700584a62db4b7fbd66453e246f00a9784fd392b24303699e08adbc0bb1. The construction builds on work by s-d-h, 0thomas and [tanaeem-moosa](https://github.com/tanaeem-moosa/left-to-solve-biology/tree/14f8a625e3952f0f7ac4f283cb6d8c52358f753d/evidence/eden-fpp-time-constant-z2/tanaeem-moosa-1). Anton Standrik directed this investigation. OpenAI Codex constructed the new joint perturbation, physical re-evaluation and projected witnesses. Internal checks used OpenResearch.

## The numerical change

Apply data/prices.json once, relative to that original input. The stationary stencil, geometry, auxiliary currents and site matrices stay fixed. The signed changes in the eight axial entries are

    [-678543270769,-597025719377,-1031102891772,-948065034860,335266368900,-668669728912,84769556253,27192241245]

The changes in the four entries of ALIEN_UPPER_GAUGE_V3.rim_pp are

    [1033631834952,1033631834952,1033631834952,1033631834952]

Within each list, index the entries from one and multiply each by its index. Adding the two sums gives 53393120000, in units of 10^(-17). The speed numerator rises from 244709030338783178 to 244709083731903178. This is an increase of 14393120000 from the separate two-coordinate v7 certificate. The upper price is the reciprocal of the speed. Its comparison with 0.40864850 uses the exact sign of 4086485 · 244709083731903178 − 10^24, which equals 34166358349330.

## Fresh replay

Use CPython 3.12 on little-endian hardware and C++20 with signed 128-bit integers. No Python package outside the standard library is required. On macOS, execute these commands in a newly extracted folder.

    shasum -a 256 -c SHA256SUMS
    mkdir tmp
    c++ -std=c++20 -O3 -dynamiclib -o tmp/verify.dylib tools/verify.cpp
    python3.12 -IB -S tools/direct_replay.py
    shasum -a 256 -c SHA256SUMS

On Linux the analogous shared-library flags are -shared -fPIC. Keep the output filename tmp/verify.dylib. Do not disable assertions. A PAUSE file at the root stops the check at a class boundary. Rerun from the beginning after removing that file. The development system was macOS. The SHA-256 checks bind inputs and are independent of verification of the signs.

## Scope

All 2,486 physical triples and 74,969,136 raw coefficients are reconstructed. The first row has height zero and the second has gap d. Only when d=0 are the indices ordered. The numerator scale is 10^139. Every packed integer is bounded separately. Six specified coefficients of every matrix are also recomputed by scalar contractions. The two sign-sensitive rim terms have both orientations. A scalar label (mark 3) uses zero auxiliary coordinates through its exact neutral mixture. Its connectivity test uses the scalar label itself. The filter covers all permitted products on the four actual rows before any shared height alignment.

The verifier constructs 503 shared lower matrices using downward scaling by 2^58 / 10^139 and saturation at 2^62−1. It checks 76,753,116 entrywise comparisons, including all clipped leading coordinates and every discarded column. It verifies 515 products of masks, 18,542 right-hand rays and 15,435,315 priced left projections. A nonnegative coefficient is multiplied by a mass rounded downward after division by 2^143, a negative one by a mass rounded upward. Thus the result is a lower bound on the projection. Each named left projection dominates a nonnegative multiple of a ray whose right projection is nonnegative. Unpriced projections have to be nonnegative in every column. The implementation separately checks the number of covered tests including those settled by signs alone.

The first class includes deliberate counterchecks. Changing a physical cell by one beyond its permitted bound must be caught. Removing the prices and replacing a ray by a negative vector must both be rejected. The verifier then reruns the original tests. It never reads an earlier success receipt, an old physical table or a slope estimate.

This packet certifies the numerical premises only. Relating the inequalities to passage times additionally requires the geometric and probabilistic comparison. Any Lean proof and any external review should be verified separately.
