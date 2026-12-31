import Q7TriLink
import Q7TriSheet1120
import Q7RawFit1120
import Q7SStampA11200
import Q7TriSeal11200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11200 : Claim Tilt.profit Tilt.tilt 11 2 0 false :=
  pass (d:=11) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1120 Tilt.data_ok
    Face1120.readyL Face1120.readyR
    EdenSeven.R11200.complete EdenSeven.Reprice.Bill11200.checked

theorem done1120 : Claims Tilt.profit Tilt.tilt 11 2 0 :=
  one_claim full11200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1120
