import Grid
import NumC0
import NumC1
import NumC2
import NumC3
import NumC4
import NumC5
import NumH0
import NumH1
import NumH2
import NumH3
import NumH4
import NumH5
import NumP0
import NumP1
import NumP2
import NumP3
import NumP4
import NumP5
import WideRoundOps

/-! Concrete, kernel-defined integer witnesses. The tables store z + 2^46 in
little-endian 80-bit lanes, one word per level. All addresses are checked. -/
namespace LatticeNums

noncomputable def C : Nat → Nat
  | 0 => c0
  | 1 => c1
  | 2 => c2
  | 3 => c3
  | 4 => c4
  | 5 => c5
  | _ => 0

noncomputable def H : Nat → Nat
  | 0 => h0
  | 1 => h1
  | 2 => h2
  | 3 => h3
  | 4 => h4
  | 5 => h5
  | _ => 0

noncomputable def P : Nat → Nat
  | 0 => p0
  | 1 => p1
  | 2 => p2
  | 3 => p3
  | 4 => p4
  | 5 => p5
  | _ => 0

end LatticeNums
