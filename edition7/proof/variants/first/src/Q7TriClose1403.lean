import Q7TriLink
import Q7TriSheet1403
import Q7RawFit1403
import Q7SStampA14030
import Q7TriSeal14030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14030 : Claim Tilt.profit Tilt.tilt 14 0 3 false :=
  pass (d:=14) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1403 Tilt.data_ok
    Face1403.readyL Face1403.readyR
    EdenSeven.R14030.complete EdenSeven.Reprice.Bill14030.checked

theorem done1403 : Claims Tilt.profit Tilt.tilt 14 0 3 :=
  one_claim full14030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1403
