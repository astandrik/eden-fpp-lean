import Q7TriLink
import Q7TriSheet0430
import Q7RawFit0430
import Q7SStampA04300
import Q7TriSeal04300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04300 : Claim Tilt.profit Tilt.tilt 4 3 0 false :=
  pass (d:=4) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0430 Tilt.data_ok
    Face0430.readyL Face0430.readyR
    EdenSeven.R04300.complete EdenSeven.Reprice.Bill04300.checked

theorem done0430 : Claims Tilt.profit Tilt.tilt 4 3 0 :=
  one_claim full04300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0430
