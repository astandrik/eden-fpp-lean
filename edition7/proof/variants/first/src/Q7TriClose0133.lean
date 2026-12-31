import Q7TriLink
import Q7TriSheet0133
import Q7RawFit0133
import Q7SStampA01330
import Q7TriSeal01330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01330 : Claim Tilt.profit Tilt.tilt 1 3 3 false :=
  pass (d:=1) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0133 Tilt.data_ok
    Face0133.readyL Face0133.readyR
    EdenSeven.R01330.complete EdenSeven.Reprice.Bill01330.checked

theorem done0133 : Claims Tilt.profit Tilt.tilt 1 3 3 :=
  one_claim full01330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0133
