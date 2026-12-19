import TrCashData

namespace EdenTri.Cash
open Packet
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 800000

theorem safe : ∀ k : Bool, ∀ s t : Fin 4, ∀ i : Fin 145,
    let d := (i.val : ℤ) - 72
    0 ≤ code k s t d ∧ code k s t d ≤ denom ∧
      code k s t d + code k t s (-d) = denom ∧
      (d < 72 → code k s t d ≤ code k s t (d+1)) ∧
      (stop k ≤ d → d < 72 →
        (denom - code k s t (d+1))*200 = (denom - code k s t d)*197) := by
  decide +kernel

theorem denom_pos : 0 < denom := by decide +kernel

theorem room : (denom + betaNumer) * (Paid.den01:ℤ) < 2^1535 := by
  decide +kernel

theorem beta_data : 0 < betaNumer ∧ betaNumer * 250000000000 = denom := by
  decide +kernel

end EdenTri.Cash
#print axioms EdenTri.Cash.safe
#print axioms EdenTri.Cash.room
#print axioms EdenTri.Cash.beta_data
