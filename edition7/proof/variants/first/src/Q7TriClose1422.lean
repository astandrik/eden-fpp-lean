import Q7TriLink
import Q7TriSheet1422
import Q7RawFit1422
import Q7SStampA14220
import Q7TriSeal14220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14220 : Claim Tilt.profit Tilt.tilt 14 2 2 false :=
  pass (d:=14) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1422 Tilt.data_ok
    Face1422.readyL Face1422.readyR
    EdenSeven.R14220.complete EdenSeven.Reprice.Bill14220.checked

theorem done1422 : Claims Tilt.profit Tilt.tilt 14 2 2 :=
  one_claim full14220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1422
