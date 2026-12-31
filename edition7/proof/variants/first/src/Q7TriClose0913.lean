import Q7TriLink
import Q7TriSheet0913
import Q7RawFit0913
import Q7SStampA09130
import Q7TriSeal09130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09130 : Claim Tilt.profit Tilt.tilt 9 1 3 false :=
  pass (d:=9) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0913 Tilt.data_ok
    Face0913.readyL Face0913.readyR
    EdenSeven.R09130.complete EdenSeven.Reprice.Bill09130.checked

theorem done0913 : Claims Tilt.profit Tilt.tilt 9 1 3 :=
  one_claim full09130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0913
