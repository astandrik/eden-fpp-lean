import Q7TriLink
import Q7TriSheet1432
import Q7RawFit1432
import Q7SStampA14320
import Q7TriSeal14320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14320 : Claim Tilt.profit Tilt.tilt 14 3 2 false :=
  pass (d:=14) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1432 Tilt.data_ok
    Face1432.readyL Face1432.readyR
    EdenSeven.R14320.complete EdenSeven.Reprice.Bill14320.checked

theorem done1432 : Claims Tilt.profit Tilt.tilt 14 3 2 :=
  one_claim full14320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1432
