import Q7TriLink
import Q7TriSheet1510
import Q7RawFit1510
import Q7SStampA15100
import Q7TriSeal15100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15100 : Claim Tilt.profit Tilt.tilt 15 1 0 false :=
  pass (d:=15) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1510 Tilt.data_ok
    Face1510.readyL Face1510.readyR
    EdenSeven.R15100.complete EdenSeven.Reprice.Bill15100.checked

theorem done1510 : Claims Tilt.profit Tilt.tilt 15 1 0 :=
  one_claim full15100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1510
