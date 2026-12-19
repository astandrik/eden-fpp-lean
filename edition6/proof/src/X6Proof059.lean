import X6StoneBridge
import X6DenseCheck059Rays
import X6DenseCheck059
import X6Lower059

namespace Signed1184.Shared.R59
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
open Raw1184.F59
abbrev input : Screen.Input := Raw1184.accepted Raw1184.F59.entry
local notation "e0" => (8 : ℕ)

theorem verified : Ray.reduced 8 0 (fun i j ↦ Screen.val 62 (Signed1184.Shared.D59.cells j) i) :=
  Raw1184.closed Raw1184.Stone.valid (a := Raw1184.F59.entry) (by decide) _ (by decide) rr0 cross0_828_h0_159

end Signed1184.Shared.R59
#print axioms Signed1184.Shared.R59.verified
