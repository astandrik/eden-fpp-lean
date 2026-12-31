import Q7TriLink
import Q7TriSheet0323
import Q7RawFit0323
import Q7SStampA03230
import Q7TriSeal03230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03230 : Claim Tilt.profit Tilt.tilt 3 2 3 false :=
  pass (d:=3) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0323 Tilt.data_ok
    Face0323.readyL Face0323.readyR
    EdenSeven.R03230.complete EdenSeven.Reprice.Bill03230.checked

theorem done0323 : Claims Tilt.profit Tilt.tilt 3 2 3 :=
  one_claim full03230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0323
