import Q7TriLink
import Q7TriSheet0520
import Q7RawFit0520
import Q7SStampA05200
import Q7TriSeal05200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05200 : Claim Tilt.profit Tilt.tilt 5 2 0 false :=
  pass (d:=5) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0520 Tilt.data_ok
    Face0520.readyL Face0520.readyR
    EdenSeven.R05200.complete EdenSeven.Reprice.Bill05200.checked

theorem done0520 : Claims Tilt.profit Tilt.tilt 5 2 0 :=
  one_claim full05200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0520
