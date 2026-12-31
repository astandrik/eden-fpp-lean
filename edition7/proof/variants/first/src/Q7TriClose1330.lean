import Q7TriLink
import Q7TriSheet1330
import Q7RawFit1330
import Q7SStampA13300
import Q7TriSeal13300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13300 : Claim Tilt.profit Tilt.tilt 13 3 0 false :=
  pass (d:=13) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1330 Tilt.data_ok
    Face1330.readyL Face1330.readyR
    EdenSeven.R13300.complete EdenSeven.Reprice.Bill13300.checked

theorem done1330 : Claims Tilt.profit Tilt.tilt 13 3 0 :=
  one_claim full13300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1330
