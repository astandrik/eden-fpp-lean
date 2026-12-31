import Q7TriLink
import Q7TriSheet1112
import Q7RawFit1112
import Q7SStampA11120
import Q7TriSeal11120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11120 : Claim Tilt.profit Tilt.tilt 11 1 2 false :=
  pass (d:=11) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1112 Tilt.data_ok
    Face1112.readyL Face1112.readyR
    EdenSeven.R11120.complete EdenSeven.Reprice.Bill11120.checked

theorem done1112 : Claims Tilt.profit Tilt.tilt 11 1 2 :=
  one_claim full11120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1112
