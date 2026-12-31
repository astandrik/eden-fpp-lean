import Q7TriLink
import Q7TriSheet1503
import Q7RawFit1503
import Q7SStampA15030
import Q7TriSeal15030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15030 : Claim Tilt.profit Tilt.tilt 15 0 3 false :=
  pass (d:=15) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1503 Tilt.data_ok
    Face1503.readyL Face1503.readyR
    EdenSeven.R15030.complete EdenSeven.Reprice.Bill15030.checked

theorem done1503 : Claims Tilt.profit Tilt.tilt 15 0 3 :=
  one_claim full15030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1503
