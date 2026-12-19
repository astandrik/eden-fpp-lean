import X6Pieces
import X6Input152

namespace Signed1184.Shared.R152
open Signed1184 Screen Poly
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
theorem r0 : Pieces.take 0 0 (input.rowOK Signed1184.Archive.book) = true := by
  decide +kernel
theorem c0 : Pieces.take 0 74 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c74 : Pieces.take 74 2 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c76 : Pieces.take 76 4 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c80 : Pieces.take 80 11 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c91 : Pieces.take 91 68 (input.slotOK Signed1184.Archive.book 0) = true := by
  decide +kernel
theorem c0_76 : Pieces.take 0 76 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 74) (m := 2) c0 c74
theorem c80_159 : Pieces.take 80 79 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 80) (n := 11) (m := 68) c80 c91
theorem c76_159 : Pieces.take 76 83 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 76) (n := 4) (m := 79) c76 c80_159
theorem c0_159 : Pieces.take 0 159 (input.slotOK Signed1184.Archive.book 0) = true :=
  Pieces.join (a := 0) (n := 76) (m := 83) c0_76 c76_159

theorem verified : Ray.reduced 0 0 (fun i j ↦ input.record j i) :=
  Pieces.closed Signed1184.Archive.valid _ (by decide) input (by decide) r0 c0_159

end Signed1184.Shared.R152
#print axioms Signed1184.Shared.R152.verified
