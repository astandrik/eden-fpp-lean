import Q7TriLink
import Q7TriSheet0221
import Q7RawFit0221
import Q7SStampA02210
import Q7TriSeal02210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02210 : Claim Tilt.profit Tilt.tilt 2 2 1 false :=
  pass (d:=2) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0221 Tilt.data_ok
    Face0221.readyL Face0221.readyR
    EdenSeven.R02210.complete EdenSeven.Reprice.Bill02210.checked

theorem done0221 : Claims Tilt.profit Tilt.tilt 2 2 1 :=
  one_claim full02210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0221
