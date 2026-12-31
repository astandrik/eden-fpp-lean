import Q7TriLink
import Q7TriSheet1020
import Q7RawFit1020
import Q7SStampA10200
import Q7TriSeal10200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10200 : Claim Tilt.profit Tilt.tilt 10 2 0 false :=
  pass (d:=10) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1020 Tilt.data_ok
    Face1020.readyL Face1020.readyR
    EdenSeven.R10200.complete EdenSeven.Reprice.Bill10200.checked

theorem done1020 : Claims Tilt.profit Tilt.tilt 10 2 0 :=
  one_claim full10200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1020
