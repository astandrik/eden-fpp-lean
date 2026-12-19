import TriEndCore

namespace EdenTri.EndPrice
open Paid
set_option autoImplicit false
set_option maxHeartbeats 40000000
set_option maxRecDepth 18000
set_option exponentiation.threshold 300000

theorem raw2 : ∀ (x : Fin 105) (t : Fin 4),
    ok 2 t ((x.val:ℤ)-51) = true := by
  decide +kernel

end EdenTri.EndPrice
#print axioms EdenTri.EndPrice.raw2
