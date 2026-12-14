# Six-width lower bound for planar exponential first-passage percolation

The proof concerns the axial time constant for i.i.d. mean-one exponential passage times on the undirected square lattice. The Lean target is `OAI.PlanarFPP.actualSourceTimeConstant (OAI.PlanarFPP.latticeEmbed ((1,0) : OAI.PlanarFPP.Vertex))`.

* `Quinn7463.checked` proves `Quinn.checkAll6 Quinn7463.g Quinn7463.f Quinn7463.R = true` using the supplied numeric witnesses.
* `Quinn7463.same` proves the separate residual bound of −42 for every admissible equal-height pair at width 11, including both orientations.
* `Quinn7463.verified` gives the lower bound log(100/59) divided by 12963743746408643/9442948102500000.
* `Quinn7463.lower_fine` gives the strict rational bound 38433408574925/100000000000000. `Quinn7463.lower` recovers the original non-strict bound 38433408574/100000000000.

## Rebuilding from the supplied inputs

Start with a fresh unpacked directory. The script needs Python 3.11 or newer, Git, the Lean and leanc binaries of Lean 4.33.1, a working C toolchain, and nine previously built dependencies at the exact revisions in `source/lake-manifest.json`. Set `EDEN_PROJECT` to the project containing those checkouts under `.lake/packages`. Set `EDEN_LEAN_BIN` to the directory containing the Lean binaries. The script makes no network requests and invokes no dependency updates.

```sh
export EDEN_LEAN_BIN=/absolute/path/to/lean-4.33.1/bin
export EDEN_PROJECT=/absolute/path/to/pinned/project
python3 -I -B recheck.py
```

The runner creates `build/` and `audit/` inside this directory, compiles one module at a time with asynchronous elaboration disabled, and reports `PASS` when the entire dependency closure succeeds. A full rebuild should start with neither output directory present. The same command resumes an interrupted run in a trusted working directory. Before resuming it rechecks the supplied inputs and the dependency graph against `closure.json`. Local receipts also bind the compiled object, source or numeral, flags, dependency receipts, Lean version, and log.

The root is `source/QuinnAudit.lean`. Its transcript in `audit/QuinnAudit.log` lists the literal types and `#print axioms` output. The runner permits only `propext`, `Quot.sound`, and `Classical.choice`. The unqualified import for downstream Lean code is `import QuinnResult` with this directory's `build/` on the module path. Use this isolated build tree to avoid mixing declarations from earlier certificates that used the same module names.

## What is checked

The six widths are 6 through 11. The depth sequence is 13, 8, 5, 4, 3, 3. At width w and depth D, an address encodes w digits in base D+1, most significant digit first. An admissible word contains a zero. The 41 files in `inputs/` contain 80-bit unsigned lanes in little-endian order with signed offset 2^46. They include all addresses and occupy 1,407,873,460 bytes. File indices start at zero for width 6. The potential is g, the antisymmetric transfer is f, the incoming charge is R, and the base cost witness is u. The level-zero charge is identically zero. Auxiliary values c, h, p are respectively floor(13728492 g / 10000000), ceil(100 g / 59), and ceil(R / 2).

`Flat.lean` emits a checked definition of type Nat for each packed input, then reads it back and compares every byte with the supplied file. The definitions contain raw natural literals. The proof modules verify the signed lane interpretations, carries, rounding, saturation, masks and address maps, as well as the actual comparisons. All cached vector values used by the positive-gap proof have checked equalities. There is no need to run an optimizer, an external scanner, or the original proposal to reproduce the theorem.

The positive gaps are tested explicitly through 13, 8, 5, 4, 4, 3 respectively. `CostTail.lean` carries the remaining finite steps by signed integer induction through 13, 8, 15, 14, 13, 13. At width 10 the extra direct step at gap 4 matters. The reserves 187335 and 41749 apply at the first saturated gaps of widths 8 and 9. `QTail.lean` covers the infinite tail. `QuinnEqual.lean` retains −42 before the uniform cap of −28 is used. `QTransfer.lean` and `QRate.lean` implement the correction 13728492/10000000 − 28/(2 × 75543584820). A further improvement using separate margins would require an additional argument.

## Provenance

The numerical starting point is bjquinn's `bjquinn-2` evidence for `eden-fpp-time-constant-z2` at commit `bb1afe0bc1fe36492f4ab6c970170707a6326e4e` in `bjquinn/left-to-solve-biology`. The original program has SHA-256 `3e5217d3d14c6b35070f6f4fe9f5bcd549b094c8391d23073836dd84ed1cd3a2`. Details of the captured data are in `provenance.json`. Numerical provenance is separate from the checked theorem, which relies on the explicit witnesses and their verified properties. See the accompanying source licenses.
