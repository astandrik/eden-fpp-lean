import Q7TriLink
import Q7TriSheet0130
import Q7RawFit0130
import Q7SStampA01300
import Q7TriSeal01300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01300 : Claim Tilt.profit Tilt.tilt 1 3 0 false :=
  pass (d:=1) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0130 Tilt.data_ok
    Face0130.readyL Face0130.readyR
    EdenSeven.R01300.complete EdenSeven.Reprice.Bill01300.checked

theorem done0130 : Claims Tilt.profit Tilt.tilt 1 3 0 :=
  one_claim full01300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0130
