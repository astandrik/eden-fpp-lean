import Q7TriLink
import Q7TriSheet0703
import Q7RawFit0703
import Q7SStampA07030
import Q7TriSeal07030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07030 : Claim Tilt.profit Tilt.tilt 7 0 3 false :=
  pass (d:=7) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0703 Tilt.data_ok
    Face0703.readyL Face0703.readyR
    EdenSeven.R07030.complete EdenSeven.Reprice.Bill07030.checked

theorem done0703 : Claims Tilt.profit Tilt.tilt 7 0 3 :=
  one_claim full07030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0703
