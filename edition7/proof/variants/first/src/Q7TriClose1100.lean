import Q7TriLink
import Q7TriSheet1100
import Q7RawFit1100
import Q7SStampA11000
import Q7TriSeal11000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11000 : Claim Tilt.profit Tilt.tilt 11 0 0 false :=
  pass (d:=11) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1100 Tilt.data_ok
    Face1100.readyL Face1100.readyR
    EdenSeven.R11000.complete EdenSeven.Reprice.Bill11000.checked

theorem done1100 : Claims Tilt.profit Tilt.tilt 11 0 0 :=
  one_claim full11000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1100
