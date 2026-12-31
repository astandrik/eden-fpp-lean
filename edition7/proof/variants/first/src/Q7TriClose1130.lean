import Q7TriLink
import Q7TriSheet1130
import Q7RawFit1130
import Q7SStampA11300
import Q7TriSeal11300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11300 : Claim Tilt.profit Tilt.tilt 11 3 0 false :=
  pass (d:=11) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1130 Tilt.data_ok
    Face1130.readyL Face1130.readyR
    EdenSeven.R11300.complete EdenSeven.Reprice.Bill11300.checked

theorem done1130 : Claims Tilt.profit Tilt.tilt 11 3 0 :=
  one_claim full11300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1130
