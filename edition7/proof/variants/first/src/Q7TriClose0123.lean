import Q7TriLink
import Q7TriSheet0123
import Q7RawFit0123
import Q7SStampA01230
import Q7TriSeal01230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01230 : Claim Tilt.profit Tilt.tilt 1 2 3 false :=
  pass (d:=1) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0123 Tilt.data_ok
    Face0123.readyL Face0123.readyR
    EdenSeven.R01230.complete EdenSeven.Reprice.Bill01230.checked

theorem done0123 : Claims Tilt.profit Tilt.tilt 1 2 3 :=
  one_claim full01230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0123
