import Q7TriLink
import Q7TriSheet0033
import Q7RawFit0033
import Q7SStampA00330
import Q7TriSeal00330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00330 : Claim Tilt.profit Tilt.tilt 0 3 3 false :=
  pass (d:=0) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0033 Tilt.data_ok
    Face0033.readyL Face0033.readyR
    EdenSeven.R00330.complete EdenSeven.Reprice.Bill00330.checked

theorem done0033 : Claims Tilt.profit Tilt.tilt 0 3 3 :=
  one_claim full00330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0033
