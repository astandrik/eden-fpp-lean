import X6Pieces
import X6Input166

namespace Signed1184.Shared.R166
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
theorem r0 : Pieces.take 0 0 (input.rowOK Signed1184.Archive.book) = true := by
  decide +kernel
theorem c0 : Pieces.take 0 71 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c71 : Pieces.take 71 2 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c73 : Pieces.take 73 16 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c89 : Pieces.take 89 70 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c0_73 : Pieces.take 0 73 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 71) (m := 2) c0 c71
theorem c73_159 : Pieces.take 73 86 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 73) (n := 16) (m := 70) c73 c89
theorem c0_159 : Pieces.take 0 159 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 73) (m := 86) c0_73 c73_159

theorem verified : Ray.reduced 0 0 (fun i j ↦ input.record j i) :=
  Pieces.closed Signed1184.Archive.valid _ (by decide) input (by decide) r0 c0_159

end Signed1184.Shared.R166
#print axioms Signed1184.Shared.R166.verified
