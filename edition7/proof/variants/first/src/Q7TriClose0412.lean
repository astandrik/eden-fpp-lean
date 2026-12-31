import Q7TriLink
import Q7TriSheet0412
import Q7RawFit0412
import Q7SStampA04120
import Q7TriSeal04120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04120 : Claim Tilt.profit Tilt.tilt 4 1 2 false :=
  pass (d:=4) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0412 Tilt.data_ok
    Face0412.readyL Face0412.readyR
    EdenSeven.R04120.complete EdenSeven.Reprice.Bill04120.checked

theorem done0412 : Claims Tilt.profit Tilt.tilt 4 1 2 :=
  one_claim full04120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0412
