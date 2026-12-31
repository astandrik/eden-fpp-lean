import Q7TriLink
import Q7TriSheet1222
import Q7RawFit1222
import Q7SStampA12220
import Q7TriSeal12220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12220 : Claim Tilt.profit Tilt.tilt 12 2 2 false :=
  pass (d:=12) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1222 Tilt.data_ok
    Face1222.readyL Face1222.readyR
    EdenSeven.R12220.complete EdenSeven.Reprice.Bill12220.checked

theorem done1222 : Claims Tilt.profit Tilt.tilt 12 2 2 :=
  one_claim full12220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1222
