import X6Pieces
import X6Input098

namespace Signed1184.Shared.R98
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
theorem r0 : Pieces.take 0 0 (input.rowOK Signed1184.Archive.book) = true := by
  decide +kernel
theorem c0 : Pieces.take 0 74 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c74 : Pieces.take 74 5 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c79 : Pieces.take 79 4 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c83 : Pieces.take 83 76 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c0_79 : Pieces.take 0 79 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 74) (m := 5) c0 c74
theorem c79_159 : Pieces.take 79 80 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 79) (n := 4) (m := 76) c79 c83
theorem c0_159 : Pieces.take 0 159 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 79) (m := 80) c0_79 c79_159

theorem verified : Ray.reduced 0 0 (fun i j ↦ input.record j i) :=
  Pieces.closed Signed1184.Archive.valid _ (by decide) input (by decide) r0 c0_159

end Signed1184.Shared.R98
#print axioms Signed1184.Shared.R98.verified
