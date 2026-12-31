import Q7TriLink
import Q7TriSheet0213
import Q7RawFit0213
import Q7SStampA02130
import Q7TriSeal02130

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02130 : Claim Tilt.profit Tilt.tilt 2 1 3 false :=
  pass (d:=2) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0213 Tilt.data_ok
    Face0213.readyL Face0213.readyR
    EdenSeven.R02130.complete EdenSeven.Reprice.Bill02130.checked

theorem done0213 : Claims Tilt.profit Tilt.tilt 2 1 3 :=
  one_claim full02130 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0213
