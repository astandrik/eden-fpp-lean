import Q7TriLink
import Q7TriSheet1411
import Q7RawFit1411
import Q7SStampA14110
import Q7TriSeal14110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14110 : Claim Tilt.profit Tilt.tilt 14 1 1 false :=
  pass (d:=14) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1411 Tilt.data_ok
    Face1411.readyL Face1411.readyR
    EdenSeven.R14110.complete EdenSeven.Reprice.Bill14110.checked

theorem done1411 : Claims Tilt.profit Tilt.tilt 14 1 1 :=
  one_claim full14110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1411
