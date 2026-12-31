import Q7TriLink
import Q7TriSheet0530
import Q7RawFit0530
import Q7SStampA05300
import Q7TriSeal05300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05300 : Claim Tilt.profit Tilt.tilt 5 3 0 false :=
  pass (d:=5) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0530 Tilt.data_ok
    Face0530.readyL Face0530.readyR
    EdenSeven.R05300.complete EdenSeven.Reprice.Bill05300.checked

theorem done0530 : Claims Tilt.profit Tilt.tilt 5 3 0 :=
  one_claim full05300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0530
