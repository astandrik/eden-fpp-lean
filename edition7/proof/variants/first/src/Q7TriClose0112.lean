import Q7TriLink
import Q7TriSheet0112
import Q7RawFit0112
import Q7SStampA01120
import Q7TriSeal01120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01120 : Claim Tilt.profit Tilt.tilt 1 1 2 false :=
  pass (d:=1) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0112 Tilt.data_ok
    Face0112.readyL Face0112.readyR
    EdenSeven.R01120.complete EdenSeven.Reprice.Bill01120.checked

theorem done0112 : Claims Tilt.profit Tilt.tilt 1 1 2 :=
  one_claim full01120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0112
