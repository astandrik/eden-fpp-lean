import Q7TriLink
import Q7TriSheet0103
import Q7RawFit0103
import Q7SStampA01030
import Q7TriSeal01030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01030 : Claim Tilt.profit Tilt.tilt 1 0 3 false :=
  pass (d:=1) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0103 Tilt.data_ok
    Face0103.readyL Face0103.readyR
    EdenSeven.R01030.complete EdenSeven.Reprice.Bill01030.checked

theorem done0103 : Claims Tilt.profit Tilt.tilt 1 0 3 :=
  one_claim full01030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0103
