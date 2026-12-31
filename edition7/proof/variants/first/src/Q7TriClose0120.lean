import Q7TriLink
import Q7TriSheet0120
import Q7RawFit0120
import Q7SStampA01200
import Q7TriSeal01200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01200 : Claim Tilt.profit Tilt.tilt 1 2 0 false :=
  pass (d:=1) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0120 Tilt.data_ok
    Face0120.readyL Face0120.readyR
    EdenSeven.R01200.complete EdenSeven.Reprice.Bill01200.checked

theorem done0120 : Claims Tilt.profit Tilt.tilt 1 2 0 :=
  one_claim full01200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0120
