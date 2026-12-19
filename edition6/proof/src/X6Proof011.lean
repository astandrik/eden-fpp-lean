import X6StoneBridge
import X6DenseCheck011Rays
import X6DenseCheck011
import X6Lower011

namespace Signed1184.Shared.R11
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
open Raw1184.F11
abbrev input : Screen.Input := Raw1184.accepted Raw1184.F11.entry
local notation "e0" => (2 : ℕ)

theorem verified : Ray.reduced 2 0 (fun i j ↦ Screen.val 62 (Signed1184.Shared.D11.cells j) i) :=
  Raw1184.closed Raw1184.Stone.valid (a := Raw1184.F11.entry) (by decide) _ (by decide) rr0_8 cross0_828_h0_159

end Signed1184.Shared.R11
#print axioms Signed1184.Shared.R11.verified
