import Q7TiltCode

namespace EdenQuad.Tilt
open Paid
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 500000

theorem tests1 : ∀ k : Fin 26, ∀ s t : Fin 4,
    test 1 s ((k.val:ℤ)-12,t) = true := by
  decide +kernel

end EdenQuad.Tilt
#print axioms EdenQuad.Tilt.tests1
