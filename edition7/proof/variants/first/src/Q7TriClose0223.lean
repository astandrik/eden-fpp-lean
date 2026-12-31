import Q7TriLink
import Q7TriSheet0223
import Q7RawFit0223
import Q7SStampA02230
import Q7TriSeal02230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02230 : Claim Tilt.profit Tilt.tilt 2 2 3 false :=
  pass (d:=2) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0223 Tilt.data_ok
    Face0223.readyL Face0223.readyR
    EdenSeven.R02230.complete EdenSeven.Reprice.Bill02230.checked

theorem done0223 : Claims Tilt.profit Tilt.tilt 2 2 3 :=
  one_claim full02230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0223
