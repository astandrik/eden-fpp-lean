import Q7TriLink
import Q7TriSheet0322
import Q7RawFit0322
import Q7SStampA03220
import Q7TriSeal03220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03220 : Claim Tilt.profit Tilt.tilt 3 2 2 false :=
  pass (d:=3) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0322 Tilt.data_ok
    Face0322.readyL Face0322.readyR
    EdenSeven.R03220.complete EdenSeven.Reprice.Bill03220.checked

theorem done0322 : Claims Tilt.profit Tilt.tilt 3 2 2 :=
  one_claim full03220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0322
