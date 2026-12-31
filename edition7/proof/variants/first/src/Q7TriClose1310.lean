import Q7TriLink
import Q7TriSheet1310
import Q7RawFit1310
import Q7SStampA13100
import Q7TriSeal13100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13100 : Claim Tilt.profit Tilt.tilt 13 1 0 false :=
  pass (d:=13) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1310 Tilt.data_ok
    Face1310.readyL Face1310.readyR
    EdenSeven.R13100.complete EdenSeven.Reprice.Bill13100.checked

theorem done1310 : Claims Tilt.profit Tilt.tilt 13 1 0 :=
  one_claim full13100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1310
