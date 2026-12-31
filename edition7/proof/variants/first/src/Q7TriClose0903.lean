import Q7TriLink
import Q7TriSheet0903
import Q7RawFit0903
import Q7SStampA09030
import Q7TriSeal09030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09030 : Claim Tilt.profit Tilt.tilt 9 0 3 false :=
  pass (d:=9) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0903 Tilt.data_ok
    Face0903.readyL Face0903.readyR
    EdenSeven.R09030.complete EdenSeven.Reprice.Bill09030.checked

theorem done0903 : Claims Tilt.profit Tilt.tilt 9 0 3 :=
  one_claim full09030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0903
