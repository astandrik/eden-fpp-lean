import Q7TriLink
import Q7TriSheet0713
import Q7RawFit0713
import Q7SStampA07130
import Q7TriSeal07130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07130 : Claim Tilt.profit Tilt.tilt 7 1 3 false :=
  pass (d:=7) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0713 Tilt.data_ok
    Face0713.readyL Face0713.readyR
    EdenSeven.R07130.complete EdenSeven.Reprice.Bill07130.checked

theorem done0713 : Claims Tilt.profit Tilt.tilt 7 1 3 :=
  one_claim full07130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0713
