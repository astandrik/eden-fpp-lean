import Q7TriLink
import Q7TriSheet0333
import Q7RawFit0333
import Q7SStampA03330
import Q7TriSeal03330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03330 : Claim Tilt.profit Tilt.tilt 3 3 3 false :=
  pass (d:=3) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0333 Tilt.data_ok
    Face0333.readyL Face0333.readyR
    EdenSeven.R03330.complete EdenSeven.Reprice.Bill03330.checked

theorem done0333 : Claims Tilt.profit Tilt.tilt 3 3 3 :=
  one_claim full03330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0333
