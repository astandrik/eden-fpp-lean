import Q7TriLink
import Q7TriSheet0211
import Q7RawFit0211
import Q7SStampA02110
import Q7TriSeal02110

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02110 : Claim Tilt.profit Tilt.tilt 2 1 1 false :=
  pass (d:=2) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0211 Tilt.data_ok
    Face0211.readyL Face0211.readyR
    EdenSeven.R02110.complete EdenSeven.Reprice.Bill02110.checked

theorem done0211 : Claims Tilt.profit Tilt.tilt 2 1 1 :=
  one_claim full02110 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0211
