import Q7TriLink
import Q7TriSheet0921
import Q7RawFit0921
import Q7SStampA09210
import Q7TriSeal09210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09210 : Claim Tilt.profit Tilt.tilt 9 2 1 false :=
  pass (d:=9) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0921 Tilt.data_ok
    Face0921.readyL Face0921.readyR
    EdenSeven.R09210.complete EdenSeven.Reprice.Bill09210.checked

theorem done0921 : Claims Tilt.profit Tilt.tilt 9 2 1 :=
  one_claim full09210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0921
