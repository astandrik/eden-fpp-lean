import Q7TriLink
import Q7TriSheet0121
import Q7RawFit0121
import Q7SStampA01210
import Q7TriSeal01210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01210 : Claim Tilt.profit Tilt.tilt 1 2 1 false :=
  pass (d:=1) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0121 Tilt.data_ok
    Face0121.readyL Face0121.readyR
    EdenSeven.R01210.complete EdenSeven.Reprice.Bill01210.checked

theorem done0121 : Claims Tilt.profit Tilt.tilt 1 2 1 :=
  one_claim full01210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0121
