import Q7TriLink
import Q7TriSheet1033
import Q7RawFit1033
import Q7SStampA10330
import Q7TriSeal10330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10330 : Claim Tilt.profit Tilt.tilt 10 3 3 false :=
  pass (d:=10) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1033 Tilt.data_ok
    Face1033.readyL Face1033.readyR
    EdenSeven.R10330.complete EdenSeven.Reprice.Bill10330.checked

theorem done1033 : Claims Tilt.profit Tilt.tilt 10 3 3 :=
  one_claim full10330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1033
