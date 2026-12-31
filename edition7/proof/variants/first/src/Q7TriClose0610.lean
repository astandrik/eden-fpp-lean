import Q7TriLink
import Q7TriSheet0610
import Q7RawFit0610
import Q7SStampA06100
import Q7TriSeal06100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06100 : Claim Tilt.profit Tilt.tilt 6 1 0 false :=
  pass (d:=6) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0610 Tilt.data_ok
    Face0610.readyL Face0610.readyR
    EdenSeven.R06100.complete EdenSeven.Reprice.Bill06100.checked

theorem done0610 : Claims Tilt.profit Tilt.tilt 6 1 0 :=
  one_claim full06100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0610
