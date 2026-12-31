import Q7TriLink
import Q7TriSheet0023
import Q7RawFit0023
import Q7SStampA00230
import Q7TriSeal00230

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00230 : Claim Tilt.profit Tilt.tilt 0 2 3 false :=
  pass (d:=0) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0023 Tilt.data_ok
    Face0023.readyL Face0023.readyR
    EdenSeven.R00230.complete EdenSeven.Reprice.Bill00230.checked

theorem done0023 : Claims Tilt.profit Tilt.tilt 0 2 3 :=
  one_claim full00230 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0023
