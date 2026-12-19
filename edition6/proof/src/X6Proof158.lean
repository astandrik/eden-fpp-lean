import X6Pieces
import X6Input158

namespace Signed1184.Shared.R158
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
theorem r0 : Pieces.take 0 0 (input.rowOK Signed1184.Archive.book) = true := by
  decide +kernel
theorem c0 : Pieces.take 0 159 (input.slotOK Signed1184.Archive.book 7) = true := by
  decide +kernel

theorem verified : Ray.reduced 7 0 (fun i j ↦ input.record j i) :=
  Pieces.closed Signed1184.Archive.valid _ (by decide) input (by decide) r0 c0

end Signed1184.Shared.R158
#print axioms Signed1184.Shared.R158.verified
