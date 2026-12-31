import Q7TriLink
import Q7TriSheet0302
import Q7RawFit0302
import Q7SStampA03020
import Q7TriSeal03020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03020 : Claim Tilt.profit Tilt.tilt 3 0 2 false :=
  pass (d:=3) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0302 Tilt.data_ok
    Face0302.readyL Face0302.readyR
    EdenSeven.R03020.complete EdenSeven.Reprice.Bill03020.checked

theorem done0302 : Claims Tilt.profit Tilt.tilt 3 0 2 :=
  one_claim full03020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0302
