import Q7TriLink
import Q7TriSheet1022
import Q7RawFit1022
import Q7SStampA10220
import Q7TriSeal10220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10220 : Claim Tilt.profit Tilt.tilt 10 2 2 false :=
  pass (d:=10) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1022 Tilt.data_ok
    Face1022.readyL Face1022.readyR
    EdenSeven.R10220.complete EdenSeven.Reprice.Bill10220.checked

theorem done1022 : Claims Tilt.profit Tilt.tilt 10 2 2 :=
  one_claim full10220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1022
