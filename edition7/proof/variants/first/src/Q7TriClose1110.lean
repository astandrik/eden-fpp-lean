import Q7TriLink
import Q7TriSheet1110
import Q7RawFit1110
import Q7SStampA11100
import Q7TriSeal11100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11100 : Claim Tilt.profit Tilt.tilt 11 1 0 false :=
  pass (d:=11) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1110 Tilt.data_ok
    Face1110.readyL Face1110.readyR
    EdenSeven.R11100.complete EdenSeven.Reprice.Bill11100.checked

theorem done1110 : Claims Tilt.profit Tilt.tilt 11 1 0 :=
  one_claim full11100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1110
