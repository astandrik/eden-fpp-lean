import Q7TriLink
import Q7TriSheet0511
import Q7RawFit0511
import Q7SStampA05110
import Q7TriSeal05110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05110 : Claim Tilt.profit Tilt.tilt 5 1 1 false :=
  pass (d:=5) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0511 Tilt.data_ok
    Face0511.readyL Face0511.readyR
    EdenSeven.R05110.complete EdenSeven.Reprice.Bill05110.checked

theorem done0511 : Claims Tilt.profit Tilt.tilt 5 1 1 :=
  one_claim full05110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0511
