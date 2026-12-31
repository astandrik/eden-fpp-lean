import Q7TriLink
import Q7TriSheet1031
import Q7RawFit1031
import Q7SStampA10310
import Q7TriSeal10310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10310 : Claim Tilt.profit Tilt.tilt 10 3 1 false :=
  pass (d:=10) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1031 Tilt.data_ok
    Face1031.readyL Face1031.readyR
    EdenSeven.R10310.complete EdenSeven.Reprice.Bill10310.checked

theorem done1031 : Claims Tilt.profit Tilt.tilt 10 3 1 :=
  one_claim full10310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1031
