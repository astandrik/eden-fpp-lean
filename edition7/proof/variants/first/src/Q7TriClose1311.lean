import Q7TriLink
import Q7TriSheet1311
import Q7RawFit1311
import Q7SStampA13110
import Q7TriSeal13110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full13110 : Claim Tilt.profit Tilt.tilt 13 1 1 false :=
  pass (d:=13) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1311 Tilt.data_ok
    Face1311.readyL Face1311.readyR
    EdenSeven.R13110.complete EdenSeven.Reprice.Bill13110.checked

theorem done1311 : Claims Tilt.profit Tilt.tilt 13 1 1 :=
  one_claim full13110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1311
