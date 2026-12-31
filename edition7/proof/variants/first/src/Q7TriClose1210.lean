import Q7TriLink
import Q7TriSheet1210
import Q7RawFit1210
import Q7SStampA12100
import Q7TriSeal12100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12100 : Claim Tilt.profit Tilt.tilt 12 1 0 false :=
  pass (d:=12) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1210 Tilt.data_ok
    Face1210.readyL Face1210.readyR
    EdenSeven.R12100.complete EdenSeven.Reprice.Bill12100.checked

theorem done1210 : Claims Tilt.profit Tilt.tilt 12 1 0 :=
  one_claim full12100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1210
