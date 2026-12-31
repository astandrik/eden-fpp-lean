import Q7TriLink
import Q7TriSheet0503
import Q7RawFit0503
import Q7SStampA05030
import Q7TriSeal05030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05030 : Claim Tilt.profit Tilt.tilt 5 0 3 false :=
  pass (d:=5) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0503 Tilt.data_ok
    Face0503.readyL Face0503.readyR
    EdenSeven.R05030.complete EdenSeven.Reprice.Bill05030.checked

theorem done0503 : Claims Tilt.profit Tilt.tilt 5 0 3 :=
  one_claim full05030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0503
