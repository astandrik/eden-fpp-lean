import Q7TriLink
import Q7TriSheet1001
import Q7RawFit1001
import Q7SStampA10010
import Q7TriSeal10010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10010 : Claim Tilt.profit Tilt.tilt 10 0 1 false :=
  pass (d:=10) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1001 Tilt.data_ok
    Face1001.readyL Face1001.readyR
    EdenSeven.R10010.complete EdenSeven.Reprice.Bill10010.checked

theorem done1001 : Claims Tilt.profit Tilt.tilt 10 0 1 :=
  one_claim full10010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1001
