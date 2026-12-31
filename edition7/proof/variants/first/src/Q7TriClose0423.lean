import Q7TriLink
import Q7TriSheet0423
import Q7RawFit0423
import Q7SStampA04230
import Q7TriSeal04230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04230 : Claim Tilt.profit Tilt.tilt 4 2 3 false :=
  pass (d:=4) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0423 Tilt.data_ok
    Face0423.readyL Face0423.readyR
    EdenSeven.R04230.complete EdenSeven.Reprice.Bill04230.checked

theorem done0423 : Claims Tilt.profit Tilt.tilt 4 2 3 :=
  one_claim full04230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0423
