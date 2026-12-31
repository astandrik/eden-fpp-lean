import Q7TriLink
import Q7TriSheet1320
import Q7RawFit1320
import Q7SStampA13200
import Q7TriSeal13200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13200 : Claim Tilt.profit Tilt.tilt 13 2 0 false :=
  pass (d:=13) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1320 Tilt.data_ok
    Face1320.readyL Face1320.readyR
    EdenSeven.R13200.complete EdenSeven.Reprice.Bill13200.checked

theorem done1320 : Claims Tilt.profit Tilt.tilt 13 2 0 :=
  one_claim full13200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1320
