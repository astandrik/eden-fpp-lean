import Q7TriLink
import Q7TriSheet0113
import Q7RawFit0113
import Q7SStampA01130
import Q7TriSeal01130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01130 : Claim Tilt.profit Tilt.tilt 1 1 3 false :=
  pass (d:=1) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0113 Tilt.data_ok
    Face0113.readyL Face0113.readyR
    EdenSeven.R01130.complete EdenSeven.Reprice.Bill01130.checked

theorem done0113 : Claims Tilt.profit Tilt.tilt 1 1 3 :=
  one_claim full01130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0113
