import Q7TriLink
import Q7TriSheet0312
import Q7RawFit0312
import Q7SStampA03120
import Q7TriSeal03120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03120 : Claim Tilt.profit Tilt.tilt 3 1 2 false :=
  pass (d:=3) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0312 Tilt.data_ok
    Face0312.readyL Face0312.readyR
    EdenSeven.R03120.complete EdenSeven.Reprice.Bill03120.checked

theorem done0312 : Claims Tilt.profit Tilt.tilt 3 1 2 :=
  one_claim full03120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0312
