import Q7TriLink
import Q7TriSheet1131
import Q7RawFit1131
import Q7SStampA11310
import Q7TriSeal11310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11310 : Claim Tilt.profit Tilt.tilt 11 3 1 false :=
  pass (d:=11) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1131 Tilt.data_ok
    Face1131.readyL Face1131.readyR
    EdenSeven.R11310.complete EdenSeven.Reprice.Bill11310.checked

theorem done1131 : Claims Tilt.profit Tilt.tilt 11 3 1 :=
  one_claim full11310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1131
