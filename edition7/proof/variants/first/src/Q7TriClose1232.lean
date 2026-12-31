import Q7TriLink
import Q7TriSheet1232
import Q7RawFit1232
import Q7SStampA12320
import Q7TriSeal12320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12320 : Claim Tilt.profit Tilt.tilt 12 3 2 false :=
  pass (d:=12) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1232 Tilt.data_ok
    Face1232.readyL Face1232.readyR
    EdenSeven.R12320.complete EdenSeven.Reprice.Bill12320.checked

theorem done1232 : Claims Tilt.profit Tilt.tilt 12 3 2 :=
  one_claim full12320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1232
