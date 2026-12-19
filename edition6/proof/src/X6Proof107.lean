import X6Pieces
import X6Input107

namespace Signed1184.Shared.R107
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
theorem r0 : Pieces.take 0 0 (input.rowOK Signed1184.Archive.book) = true := by
  decide +kernel
theorem c0 : Pieces.take 0 84 (input.slotOK Signed1184.Archive.book 4) = true := by
  decide +kernel
theorem c84 : Pieces.take 84 75 (input.slotOK Signed1184.Archive.book 4) = true := by
  decide +kernel
theorem c0_159 : Pieces.take 0 159 (input.slotOK Signed1184.Archive.book 4) = true :=
  Pieces.join (a := 0) (n := 84) (m := 75) c0 c84

theorem verified : Ray.reduced 4 0 (fun i j ↦ input.record j i) :=
  Pieces.closed Signed1184.Archive.valid _ (by decide) input (by decide) r0 c0_159

end Signed1184.Shared.R107
#print axioms Signed1184.Shared.R107.verified
