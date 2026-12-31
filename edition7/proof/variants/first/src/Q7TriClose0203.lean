import Q7TriLink
import Q7TriSheet0203
import Q7RawFit0203
import Q7SStampA02030
import Q7TriSeal02030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02030 : Claim Tilt.profit Tilt.tilt 2 0 3 false :=
  pass (d:=2) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0203 Tilt.data_ok
    Face0203.readyL Face0203.readyR
    EdenSeven.R02030.complete EdenSeven.Reprice.Bill02030.checked

theorem done0203 : Claims Tilt.profit Tilt.tilt 2 0 3 :=
  one_claim full02030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0203
