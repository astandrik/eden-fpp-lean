import Q7TriLink
import Q7TriSheet1433
import Q7RawFit1433
import Q7SStampA14330
import Q7TriSeal14330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14330 : Claim Tilt.profit Tilt.tilt 14 3 3 false :=
  pass (d:=14) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1433 Tilt.data_ok
    Face1433.readyL Face1433.readyR
    EdenSeven.R14330.complete EdenSeven.Reprice.Bill14330.checked

theorem done1433 : Claims Tilt.profit Tilt.tilt 14 3 3 :=
  one_claim full14330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1433
