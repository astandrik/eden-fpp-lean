import Q7TriLink
import Q7TriSheet0930
import Q7RawFit0930
import Q7SStampA09300
import Q7TriSeal09300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09300 : Claim Tilt.profit Tilt.tilt 9 3 0 false :=
  pass (d:=9) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0930 Tilt.data_ok
    Face0930.readyL Face0930.readyR
    EdenSeven.R09300.complete EdenSeven.Reprice.Bill09300.checked

theorem done0930 : Claims Tilt.profit Tilt.tilt 9 3 0 :=
  one_claim full09300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0930
