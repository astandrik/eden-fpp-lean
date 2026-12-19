import GainCode

namespace EdenTri.Gain
open Paid
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 500000

theorem tests2 : ∀ k : Fin 26, ∀ s t : Fin 4,
    check 2 s ((k.val:ℤ)-12,t) = true := by
  decide +kernel

end EdenTri.Gain
#print axioms EdenTri.Gain.tests2
