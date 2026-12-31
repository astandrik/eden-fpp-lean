import Q7TriLink
import Q7TriSheet1603
import Q7RawFit1603
import Q7SStampA16030
import Q7TriSeal16030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16030 : Claim Tilt.profit Tilt.tilt 16 0 3 false :=
  pass (d:=16) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1603 Tilt.data_ok
    Face1603.readyL Face1603.readyR
    EdenSeven.R16030.complete EdenSeven.Reprice.Bill16030.checked

theorem done1603 : Claims Tilt.profit Tilt.tilt 16 0 3 :=
  one_claim full16030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1603
