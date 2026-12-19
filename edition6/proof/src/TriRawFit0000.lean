import TriRawFitBridge
import TriRawVerified
import TriRawAt0000
import TriRawFitCheck0000

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem fitted0000 : Fitted 0 0 0 EdenSix.c0000 := by
  have h : central 0 0 0 := by unfold central; omega
  exact fitted_of h (exact_all 0 0 0 h) safe0000 whole0000 count0000 rfl

end EdenTri.Raw
#check EdenTri.Raw.fitted0000
#print axioms EdenTri.Raw.fitted0000
