import Q7TriLink
import Q7TriSheet1312
import Q7RawFit1312
import Q7SStampA13120
import Q7TriSeal13120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13120 : Claim Tilt.profit Tilt.tilt 13 1 2 false :=
  pass (d:=13) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1312 Tilt.data_ok
    Face1312.readyL Face1312.readyR
    EdenSeven.R13120.complete EdenSeven.Reprice.Bill13120.checked

theorem done1312 : Claims Tilt.profit Tilt.tilt 13 1 2 :=
  one_claim full13120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1312
