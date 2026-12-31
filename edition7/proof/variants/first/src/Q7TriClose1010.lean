import Q7TriLink
import Q7TriSheet1010
import Q7RawFit1010
import Q7SStampA10100
import Q7TriSeal10100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10100 : Claim Tilt.profit Tilt.tilt 10 1 0 false :=
  pass (d:=10) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1010 Tilt.data_ok
    Face1010.readyL Face1010.readyR
    EdenSeven.R10100.complete EdenSeven.Reprice.Bill10100.checked

theorem done1010 : Claims Tilt.profit Tilt.tilt 10 1 0 :=
  one_claim full10100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1010
