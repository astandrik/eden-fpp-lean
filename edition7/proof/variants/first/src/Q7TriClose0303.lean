import Q7TriLink
import Q7TriSheet0303
import Q7RawFit0303
import Q7SStampA03030
import Q7TriSeal03030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03030 : Claim Tilt.profit Tilt.tilt 3 0 3 false :=
  pass (d:=3) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0303 Tilt.data_ok
    Face0303.readyL Face0303.readyR
    EdenSeven.R03030.complete EdenSeven.Reprice.Bill03030.checked

theorem done0303 : Claims Tilt.profit Tilt.tilt 3 0 3 :=
  one_claim full03030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0303
