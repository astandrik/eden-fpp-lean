import Q7TriLink
import Q7TriSheet0411
import Q7RawFit0411
import Q7SStampA04110
import Q7TriSeal04110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04110 : Claim Tilt.profit Tilt.tilt 4 1 1 false :=
  pass (d:=4) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0411 Tilt.data_ok
    Face0411.readyL Face0411.readyR
    EdenSeven.R04110.complete EdenSeven.Reprice.Bill04110.checked

theorem done0411 : Claims Tilt.profit Tilt.tilt 4 1 1 :=
  one_claim full04110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0411
