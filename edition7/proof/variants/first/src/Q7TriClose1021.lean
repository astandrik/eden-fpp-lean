import Q7TriLink
import Q7TriSheet1021
import Q7RawFit1021
import Q7SStampA10210
import Q7TriSeal10210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10210 : Claim Tilt.profit Tilt.tilt 10 2 1 false :=
  pass (d:=10) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1021 Tilt.data_ok
    Face1021.readyL Face1021.readyR
    EdenSeven.R10210.complete EdenSeven.Reprice.Bill10210.checked

theorem done1021 : Claims Tilt.profit Tilt.tilt 10 2 1 :=
  one_claim full10210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1021
