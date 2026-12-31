import Q7TriLink
import Q7TriSheet0622
import Q7RawFit0622
import Q7SStampA06220
import Q7TriSeal06220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06220 : Claim Tilt.profit Tilt.tilt 6 2 2 false :=
  pass (d:=6) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0622 Tilt.data_ok
    Face0622.readyL Face0622.readyR
    EdenSeven.R06220.complete EdenSeven.Reprice.Bill06220.checked

theorem done0622 : Claims Tilt.profit Tilt.tilt 6 2 2 :=
  one_claim full06220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0622
