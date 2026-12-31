import Q7TriLink
import Q7TriSheet1221
import Q7RawFit1221
import Q7SStampA12210
import Q7TriSeal12210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12210 : Claim Tilt.profit Tilt.tilt 12 2 1 false :=
  pass (d:=12) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1221 Tilt.data_ok
    Face1221.readyL Face1221.readyR
    EdenSeven.R12210.complete EdenSeven.Reprice.Bill12210.checked

theorem done1221 : Claims Tilt.profit Tilt.tilt 12 2 1 :=
  one_claim full12210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1221
