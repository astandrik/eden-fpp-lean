import Q7TriLink
import Q7TriSheet0313
import Q7RawFit0313
import Q7SStampA03130
import Q7TriSeal03130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03130 : Claim Tilt.profit Tilt.tilt 3 1 3 false :=
  pass (d:=3) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0313 Tilt.data_ok
    Face0313.readyL Face0313.readyR
    EdenSeven.R03130.complete EdenSeven.Reprice.Bill03130.checked

theorem done0313 : Claims Tilt.profit Tilt.tilt 3 1 3 :=
  one_claim full03130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0313
