import Q7TriLink
import Q7TriSheet1030
import Q7RawFit1030
import Q7SStampA10300
import Q7TriSeal10300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10300 : Claim Tilt.profit Tilt.tilt 10 3 0 false :=
  pass (d:=10) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1030 Tilt.data_ok
    Face1030.readyL Face1030.readyR
    EdenSeven.R10300.complete EdenSeven.Reprice.Bill10300.checked

theorem done1030 : Claims Tilt.profit Tilt.tilt 10 3 0 :=
  one_claim full10300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1030
