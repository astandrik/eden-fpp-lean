import Q7TriLink
import Q7TriSheet0723
import Q7RawFit0723
import Q7SStampA07230
import Q7TriSeal07230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07230 : Claim Tilt.profit Tilt.tilt 7 2 3 false :=
  pass (d:=7) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0723 Tilt.data_ok
    Face0723.readyL Face0723.readyR
    EdenSeven.R07230.complete EdenSeven.Reprice.Bill07230.checked

theorem done0723 : Claims Tilt.profit Tilt.tilt 7 2 3 :=
  one_claim full07230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0723
