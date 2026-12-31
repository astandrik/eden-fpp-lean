import Q7TriLink
import Q7TriSheet0510
import Q7RawFit0510
import Q7SStampA05100
import Q7TriSeal05100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05100 : Claim Tilt.profit Tilt.tilt 5 1 0 false :=
  pass (d:=5) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0510 Tilt.data_ok
    Face0510.readyL Face0510.readyR
    EdenSeven.R05100.complete EdenSeven.Reprice.Bill05100.checked

theorem done0510 : Claims Tilt.profit Tilt.tilt 5 1 0 :=
  one_claim full05100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0510
