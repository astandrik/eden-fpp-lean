import Q7TriLink
import Q7TriSheet1331
import Q7RawFit1331
import Q7SStampA13310
import Q7TriSeal13310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13310 : Claim Tilt.profit Tilt.tilt 13 3 1 false :=
  pass (d:=13) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1331 Tilt.data_ok
    Face1331.readyL Face1331.readyR
    EdenSeven.R13310.complete EdenSeven.Reprice.Bill13310.checked

theorem done1331 : Claims Tilt.profit Tilt.tilt 13 3 1 :=
  one_claim full13310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1331
