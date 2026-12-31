import Q7TriLink
import Q7TriSheet1431
import Q7RawFit1431
import Q7SStampA14310
import Q7TriSeal14310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14310 : Claim Tilt.profit Tilt.tilt 14 3 1 false :=
  pass (d:=14) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1431 Tilt.data_ok
    Face1431.readyL Face1431.readyR
    EdenSeven.R14310.complete EdenSeven.Reprice.Bill14310.checked

theorem done1431 : Claims Tilt.profit Tilt.tilt 14 3 1 :=
  one_claim full14310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1431
