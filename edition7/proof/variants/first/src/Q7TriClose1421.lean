import Q7TriLink
import Q7TriSheet1421
import Q7RawFit1421
import Q7SStampA14210
import Q7TriSeal14210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14210 : Claim Tilt.profit Tilt.tilt 14 2 1 false :=
  pass (d:=14) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1421 Tilt.data_ok
    Face1421.readyL Face1421.readyR
    EdenSeven.R14210.complete EdenSeven.Reprice.Bill14210.checked

theorem done1421 : Claims Tilt.profit Tilt.tilt 14 2 1 :=
  one_claim full14210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1421
