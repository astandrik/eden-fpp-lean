import Q7TriLink
import Q7TriSheet1032
import Q7RawFit1032
import Q7SStampA10320
import Q7TriSeal10320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full10320 : Claim Tilt.profit Tilt.tilt 10 3 2 false :=
  pass (d:=10) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1032 Tilt.data_ok
    Face1032.readyL Face1032.readyR
    EdenSeven.R10320.complete EdenSeven.Reprice.Bill10320.checked

theorem done1032 : Claims Tilt.profit Tilt.tilt 10 3 2 :=
  one_claim full10320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1032
