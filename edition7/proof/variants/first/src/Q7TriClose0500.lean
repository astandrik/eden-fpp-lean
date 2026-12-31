import Q7TriLink
import Q7TriSheet0500
import Q7RawFit0500
import Q7SStampA05000
import Q7TriSeal05000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05000 : Claim Tilt.profit Tilt.tilt 5 0 0 false :=
  pass (d:=5) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0500 Tilt.data_ok
    Face0500.readyL Face0500.readyR
    EdenSeven.R05000.complete EdenSeven.Reprice.Bill05000.checked

theorem done0500 : Claims Tilt.profit Tilt.tilt 5 0 0 :=
  one_claim full05000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0500
