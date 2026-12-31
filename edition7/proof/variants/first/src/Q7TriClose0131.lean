import Q7TriLink
import Q7TriSheet0131
import Q7RawFit0131
import Q7SStampA01310
import Q7TriSeal01310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01310 : Claim Tilt.profit Tilt.tilt 1 3 1 false :=
  pass (d:=1) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0131 Tilt.data_ok
    Face0131.readyL Face0131.readyR
    EdenSeven.R01310.complete EdenSeven.Reprice.Bill01310.checked

theorem done0131 : Claims Tilt.profit Tilt.tilt 1 3 1 :=
  one_claim full01310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0131
