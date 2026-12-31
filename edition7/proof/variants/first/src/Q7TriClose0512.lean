import Q7TriLink
import Q7TriSheet0512
import Q7RawFit0512
import Q7SStampA05120
import Q7TriSeal05120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05120 : Claim Tilt.profit Tilt.tilt 5 1 2 false :=
  pass (d:=5) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0512 Tilt.data_ok
    Face0512.readyL Face0512.readyR
    EdenSeven.R05120.complete EdenSeven.Reprice.Bill05120.checked

theorem done0512 : Claims Tilt.profit Tilt.tilt 5 1 2 :=
  one_claim full05120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0512
