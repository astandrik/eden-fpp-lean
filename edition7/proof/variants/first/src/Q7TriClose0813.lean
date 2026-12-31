import Q7TriLink
import Q7TriSheet0813
import Q7RawFit0813
import Q7SStampA08130
import Q7TriSeal08130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08130 : Claim Tilt.profit Tilt.tilt 8 1 3 false :=
  pass (d:=8) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0813 Tilt.data_ok
    Face0813.readyL Face0813.readyR
    EdenSeven.R08130.complete EdenSeven.Reprice.Bill08130.checked

theorem done0813 : Claims Tilt.profit Tilt.tilt 8 1 3 :=
  one_claim full08130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0813
