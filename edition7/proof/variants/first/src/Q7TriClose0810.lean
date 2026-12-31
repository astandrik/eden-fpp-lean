import Q7TriLink
import Q7TriSheet0810
import Q7RawFit0810
import Q7SStampA08100
import Q7TriSeal08100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08100 : Claim Tilt.profit Tilt.tilt 8 1 0 false :=
  pass (d:=8) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0810 Tilt.data_ok
    Face0810.readyL Face0810.readyR
    EdenSeven.R08100.complete EdenSeven.Reprice.Bill08100.checked

theorem done0810 : Claims Tilt.profit Tilt.tilt 8 1 0 :=
  one_claim full08100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0810
