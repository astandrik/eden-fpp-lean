import Q7TriLink
import Q7TriSheet0222
import Q7RawFit0222
import Q7SStampA02220
import Q7TriSeal02220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02220 : Claim Tilt.profit Tilt.tilt 2 2 2 false :=
  pass (d:=2) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0222 Tilt.data_ok
    Face0222.readyL Face0222.readyR
    EdenSeven.R02220.complete EdenSeven.Reprice.Bill02220.checked

theorem done0222 : Claims Tilt.profit Tilt.tilt 2 2 2 :=
  one_claim full02220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0222
