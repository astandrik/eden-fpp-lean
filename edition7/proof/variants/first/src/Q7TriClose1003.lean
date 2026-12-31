import Q7TriLink
import Q7TriSheet1003
import Q7RawFit1003
import Q7SStampA10030
import Q7TriSeal10030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10030 : Claim Tilt.profit Tilt.tilt 10 0 3 false :=
  pass (d:=10) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1003 Tilt.data_ok
    Face1003.readyL Face1003.readyR
    EdenSeven.R10030.complete EdenSeven.Reprice.Bill10030.checked

theorem done1003 : Claims Tilt.profit Tilt.tilt 10 0 3 :=
  one_claim full10030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1003
