import Q7TriLink
import Q7TriSheet1000
import Q7RawFit1000
import Q7SStampA10000
import Q7TriSeal10000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10000 : Claim Tilt.profit Tilt.tilt 10 0 0 false :=
  pass (d:=10) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1000 Tilt.data_ok
    Face1000.readyL Face1000.readyR
    EdenSeven.R10000.complete EdenSeven.Reprice.Bill10000.checked

theorem done1000 : Claims Tilt.profit Tilt.tilt 10 0 0 :=
  one_claim full10000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1000
