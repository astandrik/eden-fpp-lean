import Q7TriLink
import Q7TriSheet0823
import Q7RawFit0823
import Q7SStampA08230
import Q7TriSeal08230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08230 : Claim Tilt.profit Tilt.tilt 8 2 3 false :=
  pass (d:=8) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0823 Tilt.data_ok
    Face0823.readyL Face0823.readyR
    EdenSeven.R08230.complete EdenSeven.Reprice.Bill08230.checked

theorem done0823 : Claims Tilt.profit Tilt.tilt 8 2 3 :=
  one_claim full08230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0823
