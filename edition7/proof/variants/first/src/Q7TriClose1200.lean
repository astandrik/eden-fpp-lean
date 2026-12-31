import Q7TriLink
import Q7TriSheet1200
import Q7RawFit1200
import Q7SStampA12000
import Q7TriSeal12000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12000 : Claim Tilt.profit Tilt.tilt 12 0 0 false :=
  pass (d:=12) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1200 Tilt.data_ok
    Face1200.readyL Face1200.readyR
    EdenSeven.R12000.complete EdenSeven.Reprice.Bill12000.checked

theorem done1200 : Claims Tilt.profit Tilt.tilt 12 0 0 :=
  one_claim full12000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1200
