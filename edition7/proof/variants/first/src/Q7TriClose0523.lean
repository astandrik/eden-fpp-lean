import Q7TriLink
import Q7TriSheet0523
import Q7RawFit0523
import Q7SStampA05230
import Q7TriSeal05230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05230 : Claim Tilt.profit Tilt.tilt 5 2 3 false :=
  pass (d:=5) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0523 Tilt.data_ok
    Face0523.readyL Face0523.readyR
    EdenSeven.R05230.complete EdenSeven.Reprice.Bill05230.checked

theorem done0523 : Claims Tilt.profit Tilt.tilt 5 2 3 :=
  one_claim full05230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0523
