import Q7TriLink
import Q7TriSheet0513
import Q7RawFit0513
import Q7SStampA05130
import Q7TriSeal05130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05130 : Claim Tilt.profit Tilt.tilt 5 1 3 false :=
  pass (d:=5) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0513 Tilt.data_ok
    Face0513.readyL Face0513.readyR
    EdenSeven.R05130.complete EdenSeven.Reprice.Bill05130.checked

theorem done0513 : Claims Tilt.profit Tilt.tilt 5 1 3 :=
  one_claim full05130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0513
