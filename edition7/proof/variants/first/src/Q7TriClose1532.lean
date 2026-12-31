import Q7TriLink
import Q7TriSheet1532
import Q7RawFit1532
import Q7SStampA15320
import Q7TriSeal15320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15320 : Claim Tilt.profit Tilt.tilt 15 3 2 false :=
  pass (d:=15) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1532 Tilt.data_ok
    Face1532.readyL Face1532.readyR
    EdenSeven.R15320.complete EdenSeven.Reprice.Bill15320.checked

theorem done1532 : Claims Tilt.profit Tilt.tilt 15 3 2 :=
  one_claim full15320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1532
