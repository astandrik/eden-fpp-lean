import Q7TriLink
import Q7TriSheet1512
import Q7RawFit1512
import Q7SStampA15120
import Q7TriSeal15120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15120 : Claim Tilt.profit Tilt.tilt 15 1 2 false :=
  pass (d:=15) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1512 Tilt.data_ok
    Face1512.readyL Face1512.readyR
    EdenSeven.R15120.complete EdenSeven.Reprice.Bill15120.checked

theorem done1512 : Claims Tilt.profit Tilt.tilt 15 1 2 :=
  one_claim full15120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1512
