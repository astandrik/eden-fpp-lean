import Q7TriLink
import Q7TriSheet1501
import Q7RawFit1501
import Q7SStampA15010
import Q7TriSeal15010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15010 : Claim Tilt.profit Tilt.tilt 15 0 1 false :=
  pass (d:=15) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1501 Tilt.data_ok
    Face1501.readyL Face1501.readyR
    EdenSeven.R15010.complete EdenSeven.Reprice.Bill15010.checked

theorem done1501 : Claims Tilt.profit Tilt.tilt 15 0 1 :=
  one_claim full15010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1501
