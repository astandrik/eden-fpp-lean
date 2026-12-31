import Q7TriLink
import Q7TriSheet0922
import Q7RawFit0922
import Q7SStampA09220
import Q7TriSeal09220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09220 : Claim Tilt.profit Tilt.tilt 9 2 2 false :=
  pass (d:=9) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0922 Tilt.data_ok
    Face0922.readyL Face0922.readyR
    EdenSeven.R09220.complete EdenSeven.Reprice.Bill09220.checked

theorem done0922 : Claims Tilt.profit Tilt.tilt 9 2 2 :=
  one_claim full09220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0922
