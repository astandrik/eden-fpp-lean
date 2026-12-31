import Q7TriLink
import Q7TriSheet0833
import Q7RawFit0833
import Q7SStampA08330
import Q7TriSeal08330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08330 : Claim Tilt.profit Tilt.tilt 8 3 3 false :=
  pass (d:=8) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0833 Tilt.data_ok
    Face0833.readyL Face0833.readyR
    EdenSeven.R08330.complete EdenSeven.Reprice.Bill08330.checked

theorem done0833 : Claims Tilt.profit Tilt.tilt 8 3 3 :=
  one_claim full08330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0833
