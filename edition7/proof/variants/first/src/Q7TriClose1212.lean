import Q7TriLink
import Q7TriSheet1212
import Q7RawFit1212
import Q7SStampA12120
import Q7TriSeal12120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12120 : Claim Tilt.profit Tilt.tilt 12 1 2 false :=
  pass (d:=12) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1212 Tilt.data_ok
    Face1212.readyL Face1212.readyR
    EdenSeven.R12120.complete EdenSeven.Reprice.Bill12120.checked

theorem done1212 : Claims Tilt.profit Tilt.tilt 12 1 2 :=
  one_claim full12120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1212
