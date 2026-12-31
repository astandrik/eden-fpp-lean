import Q7TriLink
import Q7TriSheet0531
import Q7RawFit0531
import Q7SStampA05310
import Q7TriSeal05310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05310 : Claim Tilt.profit Tilt.tilt 5 3 1 false :=
  pass (d:=5) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0531 Tilt.data_ok
    Face0531.readyL Face0531.readyR
    EdenSeven.R05310.complete EdenSeven.Reprice.Bill05310.checked

theorem done0531 : Claims Tilt.profit Tilt.tilt 5 3 1 :=
  one_claim full05310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0531
