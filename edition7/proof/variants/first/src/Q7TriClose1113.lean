import Q7TriLink
import Q7TriSheet1113
import Q7RawFit1113
import Q7SStampA11130
import Q7TriSeal11130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11130 : Claim Tilt.profit Tilt.tilt 11 1 3 false :=
  pass (d:=11) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1113 Tilt.data_ok
    Face1113.readyL Face1113.readyR
    EdenSeven.R11130.complete EdenSeven.Reprice.Bill11130.checked

theorem done1113 : Claims Tilt.profit Tilt.tilt 11 1 3 :=
  one_claim full11130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1113
