import X6StoneBridge
import X6DenseCheck066Rays
import X6DenseCheck066
import X6Lower066

namespace Signed1184.Shared.R66
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
open Raw1184.F66
abbrev input : Screen.Input := Raw1184.accepted Raw1184.F66.entry
local notation "e0" => (6 : ℕ)

theorem verified : Ray.reduced 6 0 (fun i j ↦ Screen.val 62 (Signed1184.Shared.D66.cells j) i) :=
  Raw1184.closed Raw1184.Stone.valid (a := Raw1184.F66.entry) (by decide) _ (by decide) rr0 cross0_828_h0_159

end Signed1184.Shared.R66
#print axioms Signed1184.Shared.R66.verified
