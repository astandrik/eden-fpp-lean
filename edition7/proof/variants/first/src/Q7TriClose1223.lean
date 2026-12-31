import Q7TriLink
import Q7TriSheet1223
import Q7RawFit1223
import Q7SStampA12230
import Q7TriSeal12230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12230 : Claim Tilt.profit Tilt.tilt 12 2 3 false :=
  pass (d:=12) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1223 Tilt.data_ok
    Face1223.readyL Face1223.readyR
    EdenSeven.R12230.complete EdenSeven.Reprice.Bill12230.checked

theorem done1223 : Claims Tilt.profit Tilt.tilt 12 2 3 :=
  one_claim full12230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1223
