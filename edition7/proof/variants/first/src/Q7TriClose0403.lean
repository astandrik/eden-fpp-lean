import Q7TriLink
import Q7TriSheet0403
import Q7RawFit0403
import Q7SStampA04030
import Q7TriSeal04030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04030 : Claim Tilt.profit Tilt.tilt 4 0 3 false :=
  pass (d:=4) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0403 Tilt.data_ok
    Face0403.readyL Face0403.readyR
    EdenSeven.R04030.complete EdenSeven.Reprice.Bill04030.checked

theorem done0403 : Claims Tilt.profit Tilt.tilt 4 0 3 :=
  one_claim full04030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0403
