import Q7TCashData

namespace EdenQuad.Cash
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
        (denom - code k s t (d+1))*200 = (denom - code k s t d)*193) := by
  decide +kernel

theorem denom_pos : 0 < denom := by decide +kernel

theorem room : (denom + betaNumer) * (Paid.den01:ℤ) < 2^1535 := by
  decide +kernel

theorem beta_data : 0 ≤ betaNumer := by decide +kernel

theorem stride : ∀ s t : Fin 4, ∀ i : Fin 144,
    let d := (i.val : ℤ) - 72
    denom ≤ (code false s t (d+1) - code false s t d)*1000 := by
  decide +kernel

end EdenQuad.Cash
#print axioms EdenQuad.Cash.safe
#print axioms EdenQuad.Cash.room
#print axioms EdenQuad.Cash.beta_data

#print axioms EdenQuad.Cash.stride
