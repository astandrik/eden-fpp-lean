import Q7TriLink
import Q7TriSheet0712
import Q7RawFit0712
import Q7SStampA07120
import Q7TriSeal07120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07120 : Claim Tilt.profit Tilt.tilt 7 1 2 false :=
  pass (d:=7) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0712 Tilt.data_ok
    Face0712.readyL Face0712.readyR
    EdenSeven.R07120.complete EdenSeven.Reprice.Bill07120.checked

theorem done0712 : Claims Tilt.profit Tilt.tilt 7 1 2 :=
  one_claim full07120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0712
