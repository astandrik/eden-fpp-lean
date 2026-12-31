import Q7TriLink
import Q7TriSheet1412
import Q7RawFit1412
import Q7SStampA14120
import Q7TriSeal14120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14120 : Claim Tilt.profit Tilt.tilt 14 1 2 false :=
  pass (d:=14) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1412 Tilt.data_ok
    Face1412.readyL Face1412.readyR
    EdenSeven.R14120.complete EdenSeven.Reprice.Bill14120.checked

theorem done1412 : Claims Tilt.profit Tilt.tilt 14 1 2 :=
  one_claim full14120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1412
