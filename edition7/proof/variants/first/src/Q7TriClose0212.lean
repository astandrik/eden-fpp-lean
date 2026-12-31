import Q7TriLink
import Q7TriSheet0212
import Q7RawFit0212
import Q7SStampA02120
import Q7TriSeal02120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02120 : Claim Tilt.profit Tilt.tilt 2 1 2 false :=
  pass (d:=2) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0212 Tilt.data_ok
    Face0212.readyL Face0212.readyR
    EdenSeven.R02120.complete EdenSeven.Reprice.Bill02120.checked

theorem done0212 : Claims Tilt.profit Tilt.tilt 2 1 2 :=
  one_claim full02120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0212
