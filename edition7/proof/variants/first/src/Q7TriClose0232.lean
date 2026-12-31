import Q7TriLink
import Q7TriSheet0232
import Q7RawFit0232
import Q7SStampA02320
import Q7TriSeal02320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02320 : Claim Tilt.profit Tilt.tilt 2 3 2 false :=
  pass (d:=2) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0232 Tilt.data_ok
    Face0232.readyL Face0232.readyR
    EdenSeven.R02320.complete EdenSeven.Reprice.Bill02320.checked

theorem done0232 : Claims Tilt.profit Tilt.tilt 2 3 2 :=
  one_claim full02320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0232
