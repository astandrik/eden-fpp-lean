import X6Pieces
import X6Input111

namespace Signed1184.Shared.R111
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
theorem r0 : Pieces.take 0 0 (input.rowOK Signed1184.Archive.book) = true := by
  decide +kernel
theorem c0 : Pieces.take 0 86 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c86 : Pieces.take 86 73 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c0_159 : Pieces.take 0 159 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 86) (m := 73) c0 c86

theorem verified : Ray.reduced 0 0 (fun i j ↦ input.record j i) :=
  Pieces.closed Signed1184.Archive.valid _ (by decide) input (by decide) r0 c0_159

end Signed1184.Shared.R111
#print axioms Signed1184.Shared.R111.verified
