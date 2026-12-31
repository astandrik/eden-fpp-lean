import Q7TriLink
import Q7TriSheet0633
import Q7RawFit0633
import Q7SStampA06330
import Q7TriSeal06330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06330 : Claim Tilt.profit Tilt.tilt 6 3 3 false :=
  pass (d:=6) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0633 Tilt.data_ok
    Face0633.readyL Face0633.readyR
    EdenSeven.R06330.complete EdenSeven.Reprice.Bill06330.checked

theorem done0633 : Claims Tilt.profit Tilt.tilt 6 3 3 :=
  one_claim full06330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0633
