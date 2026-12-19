import X6ChunkBridge
import X6DenseCheck149Rays
import X6DenseCheck149_0_204
import X6DenseCheck149_204_204
import X6DenseCheck149_408_204
import X6DenseCheck149_612_216
import X6Lower149

namespace Signed1184.Shared.R149
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
open Raw1184.F149
abbrev input : Screen.Input := Raw1184.accepted Raw1184.F149.entry
local notation "e0" => (0 : ℕ)
theorem supported0_204 : Segment.supported 0 input 0 204 :=
  Raw1184.portion Raw1184.Chunks.valid0_204 (a := Raw1184.F149.entry) (by decide)
    _ (by decide) cross0_204_rates cross0_204_h0_159
theorem supported204_204 : Segment.supported 0 input 204 204 :=
  Raw1184.portion Raw1184.Chunks.valid204_204 (a := Raw1184.F149.entry) (by decide)
    _ (by decide) cross204_204_rates cross204_204_h0_159
theorem supported408_204 : Segment.supported 0 input 408 204 :=
  Raw1184.portion Raw1184.Chunks.valid408_204 (a := Raw1184.F149.entry) (by decide)
    _ (by decide) cross408_204_rates cross408_204_h0_159
theorem supported612_216 : Segment.supported 0 input 612 216 :=
  Raw1184.portion Raw1184.Chunks.valid612_216 (a := Raw1184.F149.entry) (by decide)
    _ (by decide) cross612_216_rates cross612_216_h0_159
theorem join0_408 : Segment.supported e0 input 0 408 :=
  Segment.join (m := 204) (n := 204) supported0_204 supported204_204
theorem join408_420 : Segment.supported e0 input 408 420 :=
  Segment.join (m := 204) (n := 216) supported408_204 supported612_216
theorem join0_828 : Segment.supported e0 input 0 828 :=
  Segment.join (m := 408) (n := 420) join0_408 join408_420

theorem verified : Ray.reduced 0 0 (fun i j ↦ Screen.val 62 (Signed1184.Shared.D149.cells j) i) :=
  Raw1184.combine Raw1184.Stone.valid Raw1184.F149.entry 0 rr0_79 join0_828

end Signed1184.Shared.R149
#print axioms Signed1184.Shared.R149.verified
