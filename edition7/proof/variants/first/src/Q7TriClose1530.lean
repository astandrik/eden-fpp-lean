import Q7TriLink
import Q7TriSheet1530
import Q7RawFit1530
import Q7SStampA15300
import Q7TriSeal15300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15300 : Claim Tilt.profit Tilt.tilt 15 3 0 false :=
  pass (d:=15) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1530 Tilt.data_ok
    Face1530.readyL Face1530.readyR
    EdenSeven.R15300.complete EdenSeven.Reprice.Bill15300.checked

theorem done1530 : Claims Tilt.profit Tilt.tilt 15 3 0 :=
  one_claim full15300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1530
