import Q7TriLink
import Q7TriSheet1420
import Q7RawFit1420
import Q7SStampA14200
import Q7TriSeal14200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14200 : Claim Tilt.profit Tilt.tilt 14 2 0 false :=
  pass (d:=14) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1420 Tilt.data_ok
    Face1420.readyL Face1420.readyR
    EdenSeven.R14200.complete EdenSeven.Reprice.Bill14200.checked

theorem done1420 : Claims Tilt.profit Tilt.tilt 14 2 0 :=
  one_claim full14200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1420
