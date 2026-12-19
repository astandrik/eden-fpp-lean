import TriEndData

namespace EdenTri.EndPrice
open Paid
set_option autoImplicit false
set_option maxHeartbeats 40000000
set_option maxRecDepth 18000
set_option exponentiation.threshold 300000

theorem profile1 : ∀ (d : Fin 26) (u : Msk) (s : Fin 4),
    accepts 1 u ((d.val:ℤ)-12) s = true := by
  decide +kernel

end EdenTri.EndPrice
#print axioms EdenTri.EndPrice.profile1
