import Q7TriLink
import Q7TriSheet0630
import Q7RawFit0630
import Q7SStampA06300
import Q7TriSeal06300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06300 : Claim Tilt.profit Tilt.tilt 6 3 0 false :=
  pass (d:=6) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0630 Tilt.data_ok
    Face0630.readyL Face0630.readyR
    EdenSeven.R06300.complete EdenSeven.Reprice.Bill06300.checked

theorem done0630 : Claims Tilt.profit Tilt.tilt 6 3 0 :=
  one_claim full06300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0630
