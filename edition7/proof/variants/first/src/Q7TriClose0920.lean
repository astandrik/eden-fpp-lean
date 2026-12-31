import Q7TriLink
import Q7TriSheet0920
import Q7RawFit0920
import Q7SStampA09200
import Q7TriSeal09200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09200 : Claim Tilt.profit Tilt.tilt 9 2 0 false :=
  pass (d:=9) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0920 Tilt.data_ok
    Face0920.readyL Face0920.readyR
    EdenSeven.R09200.complete EdenSeven.Reprice.Bill09200.checked

theorem done0920 : Claims Tilt.profit Tilt.tilt 9 2 0 :=
  one_claim full09200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0920
