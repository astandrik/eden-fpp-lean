import Q7TriLink
import Q7TriSheet0931
import Q7RawFit0931
import Q7SStampA09310
import Q7TriSeal09310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09310 : Claim Tilt.profit Tilt.tilt 9 3 1 false :=
  pass (d:=9) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0931 Tilt.data_ok
    Face0931.readyL Face0931.readyR
    EdenSeven.R09310.complete EdenSeven.Reprice.Bill09310.checked

theorem done0931 : Claims Tilt.profit Tilt.tilt 9 3 1 :=
  one_claim full09310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0931
