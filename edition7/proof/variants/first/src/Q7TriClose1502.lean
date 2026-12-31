import Q7TriLink
import Q7TriSheet1502
import Q7RawFit1502
import Q7SStampA15020
import Q7TriSeal15020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15020 : Claim Tilt.profit Tilt.tilt 15 0 2 false :=
  pass (d:=15) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1502 Tilt.data_ok
    Face1502.readyL Face1502.readyR
    EdenSeven.R15020.complete EdenSeven.Reprice.Bill15020.checked

theorem done1502 : Claims Tilt.profit Tilt.tilt 15 0 2 :=
  one_claim full15020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1502
