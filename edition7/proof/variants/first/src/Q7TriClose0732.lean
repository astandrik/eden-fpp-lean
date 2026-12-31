import Q7TriLink
import Q7TriSheet0732
import Q7RawFit0732
import Q7SStampA07320
import Q7TriSeal07320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07320 : Claim Tilt.profit Tilt.tilt 7 3 2 false :=
  pass (d:=7) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0732 Tilt.data_ok
    Face0732.readyL Face0732.readyR
    EdenSeven.R07320.complete EdenSeven.Reprice.Bill07320.checked

theorem done0732 : Claims Tilt.profit Tilt.tilt 7 3 2 :=
  one_claim full07320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0732
