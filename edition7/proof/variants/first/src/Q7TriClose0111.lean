import Q7TriLink
import Q7TriSheet0111
import Q7RawFit0111
import Q7SStampA01110
import Q7TriSeal01110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01110 : Claim Tilt.profit Tilt.tilt 1 1 1 false :=
  pass (d:=1) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0111 Tilt.data_ok
    Face0111.readyL Face0111.readyR
    EdenSeven.R01110.complete EdenSeven.Reprice.Bill01110.checked

theorem done0111 : Claims Tilt.profit Tilt.tilt 1 1 1 :=
  one_claim full01110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0111
