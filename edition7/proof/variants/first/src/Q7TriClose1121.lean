import Q7TriLink
import Q7TriSheet1121
import Q7RawFit1121
import Q7SStampA11210
import Q7TriSeal11210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11210 : Claim Tilt.profit Tilt.tilt 11 2 1 false :=
  pass (d:=11) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1121 Tilt.data_ok
    Face1121.readyL Face1121.readyR
    EdenSeven.R11210.complete EdenSeven.Reprice.Bill11210.checked

theorem done1121 : Claims Tilt.profit Tilt.tilt 11 2 1 :=
  one_claim full11210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1121
