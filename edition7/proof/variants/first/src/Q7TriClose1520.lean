import Q7TriLink
import Q7TriSheet1520
import Q7RawFit1520
import Q7SStampA15200
import Q7TriSeal15200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15200 : Claim Tilt.profit Tilt.tilt 15 2 0 false :=
  pass (d:=15) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1520 Tilt.data_ok
    Face1520.readyL Face1520.readyR
    EdenSeven.R15200.complete EdenSeven.Reprice.Bill15200.checked

theorem done1520 : Claims Tilt.profit Tilt.tilt 15 2 0 :=
  one_claim full15200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1520
