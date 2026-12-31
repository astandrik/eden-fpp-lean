import Q7TriLink
import Q7TriSheet1011
import Q7RawFit1011
import Q7SStampA10110
import Q7TriSeal10110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10110 : Claim Tilt.profit Tilt.tilt 10 1 1 false :=
  pass (d:=10) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1011 Tilt.data_ok
    Face1011.readyL Face1011.readyR
    EdenSeven.R10110.complete EdenSeven.Reprice.Bill10110.checked

theorem done1011 : Claims Tilt.profit Tilt.tilt 10 1 1 :=
  one_claim full10110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1011
