import Q7TriLink
import Q7TriSheet0602
import Q7RawFit0602
import Q7SStampA06020
import Q7TriSeal06020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06020 : Claim Tilt.profit Tilt.tilt 6 0 2 false :=
  pass (d:=6) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0602 Tilt.data_ok
    Face0602.readyL Face0602.readyR
    EdenSeven.R06020.complete EdenSeven.Reprice.Bill06020.checked

theorem done0602 : Claims Tilt.profit Tilt.tilt 6 0 2 :=
  one_claim full06020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0602
