import Q7TriLink
import Q7TriSheet0532
import Q7RawFit0532
import Q7SStampA05320
import Q7TriSeal05320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05320 : Claim Tilt.profit Tilt.tilt 5 3 2 false :=
  pass (d:=5) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0532 Tilt.data_ok
    Face0532.readyL Face0532.readyR
    EdenSeven.R05320.complete EdenSeven.Reprice.Bill05320.checked

theorem done0532 : Claims Tilt.profit Tilt.tilt 5 3 2 :=
  one_claim full05320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0532
