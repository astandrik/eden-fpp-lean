import Q7TriLink
import Q7TriSheet1133
import Q7RawFit1133
import Q7SStampA11330
import Q7TriSeal11330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11330 : Claim Tilt.profit Tilt.tilt 11 3 3 false :=
  pass (d:=11) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1133 Tilt.data_ok
    Face1133.readyL Face1133.readyR
    EdenSeven.R11330.complete EdenSeven.Reprice.Bill11330.checked

theorem done1133 : Claims Tilt.profit Tilt.tilt 11 3 3 :=
  one_claim full11330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1133
