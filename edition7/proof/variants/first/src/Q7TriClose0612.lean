import Q7TriLink
import Q7TriSheet0612
import Q7RawFit0612
import Q7SStampA06120
import Q7TriSeal06120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06120 : Claim Tilt.profit Tilt.tilt 6 1 2 false :=
  pass (d:=6) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0612 Tilt.data_ok
    Face0612.readyL Face0612.readyR
    EdenSeven.R06120.complete EdenSeven.Reprice.Bill06120.checked

theorem done0612 : Claims Tilt.profit Tilt.tilt 6 1 2 :=
  one_claim full06120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0612
