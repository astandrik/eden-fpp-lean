import Q7TriLink
import Q7TriSheet1513
import Q7RawFit1513
import Q7SStampA15130
import Q7TriSeal15130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15130 : Claim Tilt.profit Tilt.tilt 15 1 3 false :=
  pass (d:=15) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1513 Tilt.data_ok
    Face1513.readyL Face1513.readyR
    EdenSeven.R15130.complete EdenSeven.Reprice.Bill15130.checked

theorem done1513 : Claims Tilt.profit Tilt.tilt 15 1 3 :=
  one_claim full15130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1513
