import Q7TriLink
import Q7TriSheet1102
import Q7RawFit1102
import Q7SStampA11020
import Q7TriSeal11020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11020 : Claim Tilt.profit Tilt.tilt 11 0 2 false :=
  pass (d:=11) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1102 Tilt.data_ok
    Face1102.readyL Face1102.readyR
    EdenSeven.R11020.complete EdenSeven.Reprice.Bill11020.checked

theorem done1102 : Claims Tilt.profit Tilt.tilt 11 0 2 :=
  one_claim full11020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1102
