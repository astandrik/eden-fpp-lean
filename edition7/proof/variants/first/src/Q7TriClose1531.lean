import Q7TriLink
import Q7TriSheet1531
import Q7RawFit1531
import Q7SStampA15310
import Q7TriSeal15310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15310 : Claim Tilt.profit Tilt.tilt 15 3 1 false :=
  pass (d:=15) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1531 Tilt.data_ok
    Face1531.readyL Face1531.readyR
    EdenSeven.R15310.complete EdenSeven.Reprice.Bill15310.checked

theorem done1531 : Claims Tilt.profit Tilt.tilt 15 3 1 :=
  one_claim full15310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1531
