import Q7TriLink
import Q7TriSheet1401
import Q7RawFit1401
import Q7SStampA14010
import Q7TriSeal14010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14010 : Claim Tilt.profit Tilt.tilt 14 0 1 false :=
  pass (d:=14) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1401 Tilt.data_ok
    Face1401.readyL Face1401.readyR
    EdenSeven.R14010.complete EdenSeven.Reprice.Bill14010.checked

theorem done1401 : Claims Tilt.profit Tilt.tilt 14 0 1 :=
  one_claim full14010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1401
