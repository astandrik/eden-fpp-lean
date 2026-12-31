import Q7TriLink
import Q7TriSheet1521
import Q7RawFit1521
import Q7SStampA15210
import Q7TriSeal15210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15210 : Claim Tilt.profit Tilt.tilt 15 2 1 false :=
  pass (d:=15) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1521 Tilt.data_ok
    Face1521.readyL Face1521.readyR
    EdenSeven.R15210.complete EdenSeven.Reprice.Bill15210.checked

theorem done1521 : Claims Tilt.profit Tilt.tilt 15 2 1 :=
  one_claim full15210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1521
