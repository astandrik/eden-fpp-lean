import Q7TriLink
import Q7TriSheet1423
import Q7RawFit1423
import Q7SStampA14230
import Q7TriSeal14230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14230 : Claim Tilt.profit Tilt.tilt 14 2 3 false :=
  pass (d:=14) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1423 Tilt.data_ok
    Face1423.readyL Face1423.readyR
    EdenSeven.R14230.complete EdenSeven.Reprice.Bill14230.checked

theorem done1423 : Claims Tilt.profit Tilt.tilt 14 2 3 :=
  one_claim full14230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1423
