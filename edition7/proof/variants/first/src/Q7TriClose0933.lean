import Q7TriLink
import Q7TriSheet0933
import Q7RawFit0933
import Q7SStampA09330
import Q7TriSeal09330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09330 : Claim Tilt.profit Tilt.tilt 9 3 3 false :=
  pass (d:=9) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0933 Tilt.data_ok
    Face0933.readyL Face0933.readyR
    EdenSeven.R09330.complete EdenSeven.Reprice.Bill09330.checked

theorem done0933 : Claims Tilt.profit Tilt.tilt 9 3 3 :=
  one_claim full09330 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0933
