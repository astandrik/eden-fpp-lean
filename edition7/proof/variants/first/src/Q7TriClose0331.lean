import Q7TriLink
import Q7TriSheet0331
import Q7RawFit0331
import Q7SStampA03310
import Q7TriSeal03310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03310 : Claim Tilt.profit Tilt.tilt 3 3 1 false :=
  pass (d:=3) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0331 Tilt.data_ok
    Face0331.readyL Face0331.readyR
    EdenSeven.R03310.complete EdenSeven.Reprice.Bill03310.checked

theorem done0331 : Claims Tilt.profit Tilt.tilt 3 3 1 :=
  one_claim full03310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0331
