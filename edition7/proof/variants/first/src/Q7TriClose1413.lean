import Q7TriLink
import Q7TriSheet1413
import Q7RawFit1413
import Q7SStampA14130
import Q7TriSeal14130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14130 : Claim Tilt.profit Tilt.tilt 14 1 3 false :=
  pass (d:=14) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1413 Tilt.data_ok
    Face1413.readyL Face1413.readyR
    EdenSeven.R14130.complete EdenSeven.Reprice.Bill14130.checked

theorem done1413 : Claims Tilt.profit Tilt.tilt 14 1 3 :=
  one_claim full14130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1413
