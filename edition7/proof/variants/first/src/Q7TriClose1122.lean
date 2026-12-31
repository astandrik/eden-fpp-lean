import Q7TriLink
import Q7TriSheet1122
import Q7RawFit1122
import Q7SStampA11220
import Q7TriSeal11220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11220 : Claim Tilt.profit Tilt.tilt 11 2 2 false :=
  pass (d:=11) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1122 Tilt.data_ok
    Face1122.readyL Face1122.readyR
    EdenSeven.R11220.complete EdenSeven.Reprice.Bill11220.checked

theorem done1122 : Claims Tilt.profit Tilt.tilt 11 2 2 :=
  one_claim full11220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1122
