import Q7TriLink
import Q7TriSheet0233
import Q7RawFit0233
import Q7SStampA02330
import Q7TriSeal02330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02330 : Claim Tilt.profit Tilt.tilt 2 3 3 false :=
  pass (d:=2) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0233 Tilt.data_ok
    Face0233.readyL Face0233.readyR
    EdenSeven.R02330.complete EdenSeven.Reprice.Bill02330.checked

theorem done0233 : Claims Tilt.profit Tilt.tilt 2 3 3 :=
  one_claim full02330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0233
