import Q7TriLink
import Q7TriSheet1332
import Q7RawFit1332
import Q7SStampA13320
import Q7TriSeal13320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13320 : Claim Tilt.profit Tilt.tilt 13 3 2 false :=
  pass (d:=13) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1332 Tilt.data_ok
    Face1332.readyL Face1332.readyR
    EdenSeven.R13320.complete EdenSeven.Reprice.Bill13320.checked

theorem done1332 : Claims Tilt.profit Tilt.tilt 13 3 2 :=
  one_claim full13320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1332
