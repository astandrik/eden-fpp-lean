import Q7TriLink
import Q7TriSheet0912
import Q7RawFit0912
import Q7SStampA09120
import Q7TriSeal09120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09120 : Claim Tilt.profit Tilt.tilt 9 1 2 false :=
  pass (d:=9) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0912 Tilt.data_ok
    Face0912.readyL Face0912.readyR
    EdenSeven.R09120.complete EdenSeven.Reprice.Bill09120.checked

theorem done0912 : Claims Tilt.profit Tilt.tilt 9 1 2 :=
  one_claim full09120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0912
