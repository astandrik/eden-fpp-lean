import Q7TriLink
import Q7TriSheet0413
import Q7RawFit0413
import Q7SStampA04130
import Q7TriSeal04130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04130 : Claim Tilt.profit Tilt.tilt 4 1 3 false :=
  pass (d:=4) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0413 Tilt.data_ok
    Face0413.readyL Face0413.readyR
    EdenSeven.R04130.complete EdenSeven.Reprice.Bill04130.checked

theorem done0413 : Claims Tilt.profit Tilt.tilt 4 1 3 :=
  one_claim full04130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0413
