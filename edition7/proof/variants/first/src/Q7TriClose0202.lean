import Q7TriLink
import Q7TriSheet0202
import Q7RawFit0202
import Q7SStampA02020
import Q7TriSeal02020

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02020 : Claim Tilt.profit Tilt.tilt 2 0 2 false :=
  pass (d:=2) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0202 Tilt.data_ok
    Face0202.readyL Face0202.readyR
    EdenSeven.R02020.complete EdenSeven.Reprice.Bill02020.checked

theorem done0202 : Claims Tilt.profit Tilt.tilt 2 0 2 :=
  one_claim full02020 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0202
