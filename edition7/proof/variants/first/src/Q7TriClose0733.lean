import Q7TriLink
import Q7TriSheet0733
import Q7RawFit0733
import Q7SStampA07330
import Q7TriSeal07330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07330 : Claim Tilt.profit Tilt.tilt 7 3 3 false :=
  pass (d:=7) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0733 Tilt.data_ok
    Face0733.readyL Face0733.readyR
    EdenSeven.R07330.complete EdenSeven.Reprice.Bill07330.checked

theorem done0733 : Claims Tilt.profit Tilt.tilt 7 3 3 :=
  one_claim full07330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0733
