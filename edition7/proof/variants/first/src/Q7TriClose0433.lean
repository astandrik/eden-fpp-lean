import Q7TriLink
import Q7TriSheet0433
import Q7RawFit0433
import Q7SStampA04330
import Q7TriSeal04330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04330 : Claim Tilt.profit Tilt.tilt 4 3 3 false :=
  pass (d:=4) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0433 Tilt.data_ok
    Face0433.readyL Face0433.readyR
    EdenSeven.R04330.complete EdenSeven.Reprice.Bill04330.checked

theorem done0433 : Claims Tilt.profit Tilt.tilt 4 3 3 :=
  one_claim full04330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0433
