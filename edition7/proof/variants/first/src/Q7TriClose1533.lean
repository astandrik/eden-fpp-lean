import Q7TriLink
import Q7TriSheet1533
import Q7RawFit1533
import Q7SStampA15330
import Q7TriSeal15330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15330 : Claim Tilt.profit Tilt.tilt 15 3 3 false :=
  pass (d:=15) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1533 Tilt.data_ok
    Face1533.readyL Face1533.readyR
    EdenSeven.R15330.complete EdenSeven.Reprice.Bill15330.checked

theorem done1533 : Claims Tilt.profit Tilt.tilt 15 3 3 :=
  one_claim full15330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1533
