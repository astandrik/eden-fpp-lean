import Q7TriLink
import Q7TriSheet0613
import Q7RawFit0613
import Q7SStampA06130
import Q7TriSeal06130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06130 : Claim Tilt.profit Tilt.tilt 6 1 3 false :=
  pass (d:=6) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0613 Tilt.data_ok
    Face0613.readyL Face0613.readyR
    EdenSeven.R06130.complete EdenSeven.Reprice.Bill06130.checked

theorem done0613 : Claims Tilt.profit Tilt.tilt 6 1 3 :=
  one_claim full06130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0613
