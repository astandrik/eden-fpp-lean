import Q7TriLink
import Q7TriSheet0220
import Q7RawFit0220
import Q7SStampA02200
import Q7TriSeal02200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02200 : Claim Tilt.profit Tilt.tilt 2 2 0 false :=
  pass (d:=2) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0220 Tilt.data_ok
    Face0220.readyL Face0220.readyR
    EdenSeven.R02200.complete EdenSeven.Reprice.Bill02200.checked

theorem done0220 : Claims Tilt.profit Tilt.tilt 2 2 0 :=
  one_claim full02200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0220
