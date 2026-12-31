import Q7TriLink
import Q7TriSheet0901
import Q7RawFit0901
import Q7SStampA09010
import Q7TriSeal09010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09010 : Claim Tilt.profit Tilt.tilt 9 0 1 false :=
  pass (d:=9) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0901 Tilt.data_ok
    Face0901.readyL Face0901.readyR
    EdenSeven.R09010.complete EdenSeven.Reprice.Bill09010.checked

theorem done0901 : Claims Tilt.profit Tilt.tilt 9 0 1 :=
  one_claim full09010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0901
