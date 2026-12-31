import Q7TriLink
import Q7TriSheet0230
import Q7RawFit0230
import Q7SStampA02300
import Q7TriSeal02300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02300 : Claim Tilt.profit Tilt.tilt 2 3 0 false :=
  pass (d:=2) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0230 Tilt.data_ok
    Face0230.readyL Face0230.readyR
    EdenSeven.R02300.complete EdenSeven.Reprice.Bill02300.checked

theorem done0230 : Claims Tilt.profit Tilt.tilt 2 3 0 :=
  one_claim full02300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0230
