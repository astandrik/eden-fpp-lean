import Q7TriLink
import Q7TriSheet0932
import Q7RawFit0932
import Q7SStampA09320
import Q7TriSeal09320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09320 : Claim Tilt.profit Tilt.tilt 9 3 2 false :=
  pass (d:=9) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0932 Tilt.data_ok
    Face0932.readyL Face0932.readyR
    EdenSeven.R09320.complete EdenSeven.Reprice.Bill09320.checked

theorem done0932 : Claims Tilt.profit Tilt.tilt 9 3 2 :=
  one_claim full09320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0932
