import Q7TriLink
import Q7TriSheet0420
import Q7RawFit0420
import Q7SStampA04200
import Q7TriSeal04200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04200 : Claim Tilt.profit Tilt.tilt 4 2 0 false :=
  pass (d:=4) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0420 Tilt.data_ok
    Face0420.readyL Face0420.readyR
    EdenSeven.R04200.complete EdenSeven.Reprice.Bill04200.checked

theorem done0420 : Claims Tilt.profit Tilt.tilt 4 2 0 :=
  one_claim full04200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0420
