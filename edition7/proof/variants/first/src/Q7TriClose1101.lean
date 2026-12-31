import Q7TriLink
import Q7TriSheet1101
import Q7RawFit1101
import Q7SStampA11010
import Q7TriSeal11010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11010 : Claim Tilt.profit Tilt.tilt 11 0 1 false :=
  pass (d:=11) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1101 Tilt.data_ok
    Face1101.readyL Face1101.readyR
    EdenSeven.R11010.complete EdenSeven.Reprice.Bill11010.checked

theorem done1101 : Claims Tilt.profit Tilt.tilt 11 0 1 :=
  one_claim full11010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1101
