import Q7TriLink
import Q7TriSheet0330
import Q7RawFit0330
import Q7SStampA03300
import Q7TriSeal03300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03300 : Claim Tilt.profit Tilt.tilt 3 3 0 false :=
  pass (d:=3) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0330 Tilt.data_ok
    Face0330.readyL Face0330.readyR
    EdenSeven.R03300.complete EdenSeven.Reprice.Bill03300.checked

theorem done0330 : Claims Tilt.profit Tilt.tilt 3 3 0 :=
  one_claim full03300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0330
