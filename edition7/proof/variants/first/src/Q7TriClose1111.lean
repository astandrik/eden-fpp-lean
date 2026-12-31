import Q7TriLink
import Q7TriSheet1111
import Q7RawFit1111
import Q7SStampA11110
import Q7TriSeal11110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11110 : Claim Tilt.profit Tilt.tilt 11 1 1 false :=
  pass (d:=11) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1111 Tilt.data_ok
    Face1111.readyL Face1111.readyR
    EdenSeven.R11110.complete EdenSeven.Reprice.Bill11110.checked

theorem done1111 : Claims Tilt.profit Tilt.tilt 11 1 1 :=
  one_claim full11110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1111
