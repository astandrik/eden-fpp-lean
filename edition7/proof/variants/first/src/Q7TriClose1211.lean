import Q7TriLink
import Q7TriSheet1211
import Q7RawFit1211
import Q7SStampA12110
import Q7TriSeal12110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12110 : Claim Tilt.profit Tilt.tilt 12 1 1 false :=
  pass (d:=12) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1211 Tilt.data_ok
    Face1211.readyL Face1211.readyR
    EdenSeven.R12110.complete EdenSeven.Reprice.Bill12110.checked

theorem done1211 : Claims Tilt.profit Tilt.tilt 12 1 1 :=
  one_claim full12110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1211
