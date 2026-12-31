import Q7TriLink
import Q7TriSheet0311
import Q7RawFit0311
import Q7SStampA03110
import Q7TriSeal03110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03110 : Claim Tilt.profit Tilt.tilt 3 1 1 false :=
  pass (d:=3) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0311 Tilt.data_ok
    Face0311.readyL Face0311.readyR
    EdenSeven.R03110.complete EdenSeven.Reprice.Bill03110.checked

theorem done0311 : Claims Tilt.profit Tilt.tilt 3 1 1 :=
  one_claim full03110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0311
