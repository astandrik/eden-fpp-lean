import Q7TriLink
import Q7TriSheet0332
import Q7RawFit0332
import Q7SStampA03320
import Q7TriSeal03320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03320 : Claim Tilt.profit Tilt.tilt 3 3 2 false :=
  pass (d:=3) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0332 Tilt.data_ok
    Face0332.readyL Face0332.readyR
    EdenSeven.R03320.complete EdenSeven.Reprice.Bill03320.checked

theorem done0332 : Claims Tilt.profit Tilt.tilt 3 3 2 :=
  one_claim full03320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0332
