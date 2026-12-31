import Q7TriLink
import Q7TriSheet1123
import Q7RawFit1123
import Q7SStampA11230
import Q7TriSeal11230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11230 : Claim Tilt.profit Tilt.tilt 11 2 3 false :=
  pass (d:=11) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1123 Tilt.data_ok
    Face1123.readyL Face1123.readyR
    EdenSeven.R11230.complete EdenSeven.Reprice.Bill11230.checked

theorem done1123 : Claims Tilt.profit Tilt.tilt 11 2 3 :=
  one_claim full11230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1123
