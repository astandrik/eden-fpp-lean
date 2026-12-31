import Q7TriLink
import Q7TriSheet1323
import Q7RawFit1323
import Q7SStampA13230
import Q7TriSeal13230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13230 : Claim Tilt.profit Tilt.tilt 13 2 3 false :=
  pass (d:=13) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1323 Tilt.data_ok
    Face1323.readyL Face1323.readyR
    EdenSeven.R13230.complete EdenSeven.Reprice.Bill13230.checked

theorem done1323 : Claims Tilt.profit Tilt.tilt 13 2 3 :=
  one_claim full13230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1323
