import Q7TriLink
import Q7TriSheet0432
import Q7RawFit0432
import Q7SStampA04320
import Q7TriSeal04320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04320 : Claim Tilt.profit Tilt.tilt 4 3 2 false :=
  pass (d:=4) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0432 Tilt.data_ok
    Face0432.readyL Face0432.readyR
    EdenSeven.R04320.complete EdenSeven.Reprice.Bill04320.checked

theorem done0432 : Claims Tilt.profit Tilt.tilt 4 3 2 :=
  one_claim full04320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0432
