import Q7TriLink
import Q7TriSheet0110
import Q7RawFit0110
import Q7SStampA01100
import Q7TriSeal01100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01100 : Claim Tilt.profit Tilt.tilt 1 1 0 false :=
  pass (d:=1) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0110 Tilt.data_ok
    Face0110.readyL Face0110.readyR
    EdenSeven.R01100.complete EdenSeven.Reprice.Bill01100.checked

theorem done0110 : Claims Tilt.profit Tilt.tilt 1 1 0 :=
  one_claim full01100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0110
