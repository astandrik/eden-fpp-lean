import Q7TriLink
import Q7TriSheet1213
import Q7RawFit1213
import Q7SStampA12130
import Q7TriSeal12130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12130 : Claim Tilt.profit Tilt.tilt 12 1 3 false :=
  pass (d:=12) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1213 Tilt.data_ok
    Face1213.readyL Face1213.readyR
    EdenSeven.R12130.complete EdenSeven.Reprice.Bill12130.checked

theorem done1213 : Claims Tilt.profit Tilt.tilt 12 1 3 :=
  one_claim full12130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1213
