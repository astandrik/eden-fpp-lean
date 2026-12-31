import Q7TriLink
import Q7TriSheet1410
import Q7RawFit1410
import Q7SStampA14100
import Q7TriSeal14100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14100 : Claim Tilt.profit Tilt.tilt 14 1 0 false :=
  pass (d:=14) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1410 Tilt.data_ok
    Face1410.readyL Face1410.readyR
    EdenSeven.R14100.complete EdenSeven.Reprice.Bill14100.checked

theorem done1410 : Claims Tilt.profit Tilt.tilt 14 1 0 :=
  one_claim full14100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1410
