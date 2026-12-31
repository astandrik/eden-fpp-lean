import Q7TriLink
import Q7TriSheet0231
import Q7RawFit0231
import Q7SStampA02310
import Q7TriSeal02310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02310 : Claim Tilt.profit Tilt.tilt 2 3 1 false :=
  pass (d:=2) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0231 Tilt.data_ok
    Face0231.readyL Face0231.readyR
    EdenSeven.R02310.complete EdenSeven.Reprice.Bill02310.checked

theorem done0231 : Claims Tilt.profit Tilt.tilt 2 3 1 :=
  one_claim full02310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0231
