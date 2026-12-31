import Q7TriLink
import Q7TriSheet1231
import Q7RawFit1231
import Q7SStampA12310
import Q7TriSeal12310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12310 : Claim Tilt.profit Tilt.tilt 12 3 1 false :=
  pass (d:=12) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1231 Tilt.data_ok
    Face1231.readyL Face1231.readyR
    EdenSeven.R12310.complete EdenSeven.Reprice.Bill12310.checked

theorem done1231 : Claims Tilt.profit Tilt.tilt 12 3 1 :=
  one_claim full12310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1231
