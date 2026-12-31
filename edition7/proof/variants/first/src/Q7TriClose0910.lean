import Q7TriLink
import Q7TriSheet0910
import Q7RawFit0910
import Q7SStampA09100
import Q7TriSeal09100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full09100 : Claim Tilt.profit Tilt.tilt 9 1 0 false :=
  pass (d:=9) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0910 Tilt.data_ok
    Face0910.readyL Face0910.readyR
    EdenSeven.R09100.complete EdenSeven.Reprice.Bill09100.checked

theorem done0910 : Claims Tilt.profit Tilt.tilt 9 1 0 :=
  one_claim full09100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0910
