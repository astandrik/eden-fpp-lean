import Q7TriLink
import Q7TriSheet1500
import Q7RawFit1500
import Q7SStampA15000
import Q7TriSeal15000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15000 : Claim Tilt.profit Tilt.tilt 15 0 0 false :=
  pass (d:=15) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1500 Tilt.data_ok
    Face1500.readyL Face1500.readyR
    EdenSeven.R15000.complete EdenSeven.Reprice.Bill15000.checked

theorem done1500 : Claims Tilt.profit Tilt.tilt 15 0 0 :=
  one_claim full15000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1500
