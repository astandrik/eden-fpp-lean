import Q7TriLink
import Q7TriSheet0431
import Q7RawFit0431
import Q7SStampA04310
import Q7TriSeal04310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04310 : Claim Tilt.profit Tilt.tilt 4 3 1 false :=
  pass (d:=4) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0431 Tilt.data_ok
    Face0431.readyL Face0431.readyR
    EdenSeven.R04310.complete EdenSeven.Reprice.Bill04310.checked

theorem done0431 : Claims Tilt.profit Tilt.tilt 4 3 1 :=
  one_claim full04310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0431
