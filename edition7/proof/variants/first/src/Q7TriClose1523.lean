import Q7TriLink
import Q7TriSheet1523
import Q7RawFit1523
import Q7SStampA15230
import Q7TriSeal15230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15230 : Claim Tilt.profit Tilt.tilt 15 2 3 false :=
  pass (d:=15) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1523 Tilt.data_ok
    Face1523.readyL Face1523.readyR
    EdenSeven.R15230.complete EdenSeven.Reprice.Bill15230.checked

theorem done1523 : Claims Tilt.profit Tilt.tilt 15 2 3 :=
  one_claim full15230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1523
