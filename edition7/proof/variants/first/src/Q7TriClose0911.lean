import Q7TriLink
import Q7TriSheet0911
import Q7RawFit0911
import Q7SStampA09110
import Q7TriSeal09110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09110 : Claim Tilt.profit Tilt.tilt 9 1 1 false :=
  pass (d:=9) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0911 Tilt.data_ok
    Face0911.readyL Face0911.readyR
    EdenSeven.R09110.complete EdenSeven.Reprice.Bill09110.checked

theorem done0911 : Claims Tilt.profit Tilt.tilt 9 1 1 :=
  one_claim full09110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0911
