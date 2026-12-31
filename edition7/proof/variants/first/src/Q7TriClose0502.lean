import Q7TriLink
import Q7TriSheet0502
import Q7RawFit0502
import Q7SStampA05020
import Q7TriSeal05020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05020 : Claim Tilt.profit Tilt.tilt 5 0 2 false :=
  pass (d:=5) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0502 Tilt.data_ok
    Face0502.readyL Face0502.readyR
    EdenSeven.R05020.complete EdenSeven.Reprice.Bill05020.checked

theorem done0502 : Claims Tilt.profit Tilt.tilt 5 0 2 :=
  one_claim full05020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0502
