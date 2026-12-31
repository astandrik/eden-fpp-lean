import Q7TCashData

/-! The coefficient for probe x is at slot x+50. Each offer bundles all
101 tests for the same output list. No receipt is read by this predicate. -/
namespace EdenQuad.Cash
open Paid Packet
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 500000

def strip (k : Bool) (s : Fin 4) (p : Pt) : ℤ :=
  ((slice (block k s p.2) (22-p.1).toNat 101):ℤ)

def amount (u : Msk) (s : Fin 4) (b : Pt) : ℤ :=
  score01 (table01 u (some b)) (strip false s) +
    (den01:ℤ) * (betaNumer * repeated 101 - strip true s b)

def test (u : Msk) (s : Fin 4) (b : Pt) : Bool := good 101 (amount u s b)

end EdenQuad.Cash
