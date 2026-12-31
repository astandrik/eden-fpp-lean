import Q7TriLink
import Q7TriSheet1220
import Q7RawFit1220
import Q7SStampA12200
import Q7TriSeal12200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12200 : Claim Tilt.profit Tilt.tilt 12 2 0 false :=
  pass (d:=12) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1220 Tilt.data_ok
    Face1220.readyL Face1220.readyR
    EdenSeven.R12200.complete EdenSeven.Reprice.Bill12200.checked

theorem done1220 : Claims Tilt.profit Tilt.tilt 12 2 0 :=
  one_claim full12200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1220
