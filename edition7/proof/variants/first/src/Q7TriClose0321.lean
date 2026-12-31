import Q7TriLink
import Q7TriSheet0321
import Q7RawFit0321
import Q7SStampA03210
import Q7TriSeal03210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03210 : Claim Tilt.profit Tilt.tilt 3 2 1 false :=
  pass (d:=3) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0321 Tilt.data_ok
    Face0321.readyL Face0321.readyR
    EdenSeven.R03210.complete EdenSeven.Reprice.Bill03210.checked

theorem done0321 : Claims Tilt.profit Tilt.tilt 3 2 1 :=
  one_claim full03210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0321
