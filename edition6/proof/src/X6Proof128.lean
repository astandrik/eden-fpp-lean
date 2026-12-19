import X6ChunkBridge
import X6DenseCheck128Rays
import X6DenseCheck128_0_408
import X6DenseCheck128_408_420
import X6Lower128

namespace Signed1184.Shared.R128
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
open Raw1184.F128
abbrev input : Screen.Input := Raw1184.accepted Raw1184.F128.entry
local notation "e0" => (3 : ℕ)
theorem supported0_408 : Segment.supported 3 input 0 408 :=
  Raw1184.portion Raw1184.Chunks.valid0_408 (a := Raw1184.F128.entry) (by decide)
    _ (by decide) cross0_408_rates cross0_408_h0_159
theorem supported408_420 : Segment.supported 3 input 408 420 :=
  Raw1184.portion Raw1184.Chunks.valid408_420 (a := Raw1184.F128.entry) (by decide)
    _ (by decide) cross408_420_rates cross408_420_h0_159
theorem join0_828 : Segment.supported e0 input 0 828 :=
  Segment.join (m := 408) (n := 420) supported0_408 supported408_420

theorem verified : Ray.reduced 3 0 (fun i j ↦ Screen.val 62 (Signed1184.Shared.D128.cells j) i) :=
  Raw1184.combine Raw1184.Stone.valid Raw1184.F128.entry 3 rr0_15 join0_828

end Signed1184.Shared.R128
#print axioms Signed1184.Shared.R128.verified
