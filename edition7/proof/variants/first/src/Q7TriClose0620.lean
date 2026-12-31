import Q7TriLink
import Q7TriSheet0620
import Q7RawFit0620
import Q7SStampA06200
import Q7TriSeal06200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06200 : Claim Tilt.profit Tilt.tilt 6 2 0 false :=
  pass (d:=6) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0620 Tilt.data_ok
    Face0620.readyL Face0620.readyR
    EdenSeven.R06200.complete EdenSeven.Reprice.Bill06200.checked

theorem done0620 : Claims Tilt.profit Tilt.tilt 6 2 0 :=
  one_claim full06200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0620
