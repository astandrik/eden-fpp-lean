import Q7TriLink
import Q7TriSheet0320
import Q7RawFit0320
import Q7SStampA03200
import Q7TriSeal03200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03200 : Claim Tilt.profit Tilt.tilt 3 2 0 false :=
  pass (d:=3) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0320 Tilt.data_ok
    Face0320.readyL Face0320.readyR
    EdenSeven.R03200.complete EdenSeven.Reprice.Bill03200.checked

theorem done0320 : Claims Tilt.profit Tilt.tilt 3 2 0 :=
  one_claim full03200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0320
