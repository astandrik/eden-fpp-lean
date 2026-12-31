import Q7TriLink
import Q7TriSheet0310
import Q7RawFit0310
import Q7SStampA03100
import Q7TriSeal03100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03100 : Claim Tilt.profit Tilt.tilt 3 1 0 false :=
  pass (d:=3) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0310 Tilt.data_ok
    Face0310.readyL Face0310.readyR
    EdenSeven.R03100.complete EdenSeven.Reprice.Bill03100.checked

theorem done0310 : Claims Tilt.profit Tilt.tilt 3 1 0 :=
  one_claim full03100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0310
