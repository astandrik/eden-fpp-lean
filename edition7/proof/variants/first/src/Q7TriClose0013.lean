import Q7TriLink
import Q7TriSheet0013
import Q7RawFit0013
import Q7SStampA00130
import Q7TriSeal00130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00130 : Claim Tilt.profit Tilt.tilt 0 1 3 false :=
  pass (d:=0) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0013 Tilt.data_ok
    Face0013.readyL Face0013.readyR
    EdenSeven.R00130.complete EdenSeven.Reprice.Bill00130.checked

theorem done0013 : Claims Tilt.profit Tilt.tilt 0 1 3 :=
  one_claim full00130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0013
