import Q7TriLink
import Q7TriSheet0811
import Q7RawFit0811
import Q7SStampA08110
import Q7TriSeal08110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08110 : Claim Tilt.profit Tilt.tilt 8 1 1 false :=
  pass (d:=8) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0811 Tilt.data_ok
    Face0811.readyL Face0811.readyR
    EdenSeven.R08110.complete EdenSeven.Reprice.Bill08110.checked

theorem done0811 : Claims Tilt.profit Tilt.tilt 8 1 1 :=
  one_claim full08110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0811
