import Q7TriLink
import Q7TriSheet1023
import Q7RawFit1023
import Q7SStampA10230
import Q7TriSeal10230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10230 : Claim Tilt.profit Tilt.tilt 10 2 3 false :=
  pass (d:=10) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1023 Tilt.data_ok
    Face1023.readyL Face1023.readyR
    EdenSeven.R10230.complete EdenSeven.Reprice.Bill10230.checked

theorem done1023 : Claims Tilt.profit Tilt.tilt 10 2 3 :=
  one_claim full10230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1023
