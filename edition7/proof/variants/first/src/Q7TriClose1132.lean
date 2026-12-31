import Q7TriLink
import Q7TriSheet1132
import Q7RawFit1132
import Q7SStampA11320
import Q7TriSeal11320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11320 : Claim Tilt.profit Tilt.tilt 11 3 2 false :=
  pass (d:=11) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1132 Tilt.data_ok
    Face1132.readyL Face1132.readyR
    EdenSeven.R11320.complete EdenSeven.Reprice.Bill11320.checked

theorem done1132 : Claims Tilt.profit Tilt.tilt 11 3 2 :=
  one_claim full11320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1132
