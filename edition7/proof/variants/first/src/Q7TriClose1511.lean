import Q7TriLink
import Q7TriSheet1511
import Q7RawFit1511
import Q7SStampA15110
import Q7TriSeal15110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15110 : Claim Tilt.profit Tilt.tilt 15 1 1 false :=
  pass (d:=15) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1511 Tilt.data_ok
    Face1511.readyL Face1511.readyR
    EdenSeven.R15110.complete EdenSeven.Reprice.Bill15110.checked

theorem done1511 : Claims Tilt.profit Tilt.tilt 15 1 1 :=
  one_claim full15110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1511
