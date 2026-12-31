import Q7TriLink
import Q7TriSheet0900
import Q7RawFit0900
import Q7SStampA09000
import Q7TriSeal09000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09000 : Claim Tilt.profit Tilt.tilt 9 0 0 false :=
  pass (d:=9) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0900 Tilt.data_ok
    Face0900.readyL Face0900.readyR
    EdenSeven.R09000.complete EdenSeven.Reprice.Bill09000.checked

theorem done0900 : Claims Tilt.profit Tilt.tilt 9 0 0 :=
  one_claim full09000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0900
