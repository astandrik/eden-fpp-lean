import Q7TriLink
import Q7TriSheet1013
import Q7RawFit1013
import Q7SStampA10130
import Q7TriSeal10130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10130 : Claim Tilt.profit Tilt.tilt 10 1 3 false :=
  pass (d:=10) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1013 Tilt.data_ok
    Face1013.readyL Face1013.readyR
    EdenSeven.R10130.complete EdenSeven.Reprice.Bill10130.checked

theorem done1013 : Claims Tilt.profit Tilt.tilt 10 1 3 :=
  one_claim full10130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1013
