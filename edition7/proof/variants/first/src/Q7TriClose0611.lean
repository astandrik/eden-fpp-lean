import Q7TriLink
import Q7TriSheet0611
import Q7RawFit0611
import Q7SStampA06110
import Q7TriSeal06110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06110 : Claim Tilt.profit Tilt.tilt 6 1 1 false :=
  pass (d:=6) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0611 Tilt.data_ok
    Face0611.readyL Face0611.readyR
    EdenSeven.R06110.complete EdenSeven.Reprice.Bill06110.checked

theorem done0611 : Claims Tilt.profit Tilt.tilt 6 1 1 :=
  one_claim full06110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0611
