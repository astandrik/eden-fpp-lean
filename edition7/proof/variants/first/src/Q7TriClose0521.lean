import Q7TriLink
import Q7TriSheet0521
import Q7RawFit0521
import Q7SStampA05210
import Q7TriSeal05210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05210 : Claim Tilt.profit Tilt.tilt 5 2 1 false :=
  pass (d:=5) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0521 Tilt.data_ok
    Face0521.readyL Face0521.readyR
    EdenSeven.R05210.complete EdenSeven.Reprice.Bill05210.checked

theorem done0521 : Claims Tilt.profit Tilt.tilt 5 2 1 :=
  one_claim full05210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0521
