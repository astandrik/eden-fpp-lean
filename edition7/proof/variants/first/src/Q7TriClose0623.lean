import Q7TriLink
import Q7TriSheet0623
import Q7RawFit0623
import Q7SStampA06230
import Q7TriSeal06230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06230 : Claim Tilt.profit Tilt.tilt 6 2 3 false :=
  pass (d:=6) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0623 Tilt.data_ok
    Face0623.readyL Face0623.readyR
    EdenSeven.R06230.complete EdenSeven.Reprice.Bill06230.checked

theorem done0623 : Claims Tilt.profit Tilt.tilt 6 2 3 :=
  one_claim full06230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0623
