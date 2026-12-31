import Q7TriLink
import Q7TriSheet1233
import Q7RawFit1233
import Q7SStampA12330
import Q7TriSeal12330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12330 : Claim Tilt.profit Tilt.tilt 12 3 3 false :=
  pass (d:=12) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1233 Tilt.data_ok
    Face1233.readyL Face1233.readyR
    EdenSeven.R12330.complete EdenSeven.Reprice.Bill12330.checked

theorem done1233 : Claims Tilt.profit Tilt.tilt 12 3 3 :=
  one_claim full12330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1233
