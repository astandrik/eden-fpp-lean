import Q7TriLink
import Q7TriSheet0923
import Q7RawFit0923
import Q7SStampA09230
import Q7TriSeal09230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09230 : Claim Tilt.profit Tilt.tilt 9 2 3 false :=
  pass (d:=9) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0923 Tilt.data_ok
    Face0923.readyL Face0923.readyR
    EdenSeven.R09230.complete EdenSeven.Reprice.Bill09230.checked

theorem done0923 : Claims Tilt.profit Tilt.tilt 9 2 3 :=
  one_claim full09230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0923
