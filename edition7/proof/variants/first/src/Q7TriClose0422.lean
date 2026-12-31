import Q7TriLink
import Q7TriSheet0422
import Q7RawFit0422
import Q7SStampA04220
import Q7TriSeal04220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04220 : Claim Tilt.profit Tilt.tilt 4 2 2 false :=
  pass (d:=4) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0422 Tilt.data_ok
    Face0422.readyL Face0422.readyR
    EdenSeven.R04220.complete EdenSeven.Reprice.Bill04220.checked

theorem done0422 : Claims Tilt.profit Tilt.tilt 4 2 2 :=
  one_claim full04220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0422
