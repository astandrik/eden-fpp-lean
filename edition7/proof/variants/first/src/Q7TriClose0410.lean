import Q7TriLink
import Q7TriSheet0410
import Q7RawFit0410
import Q7SStampA04100
import Q7TriSeal04100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04100 : Claim Tilt.profit Tilt.tilt 4 1 0 false :=
  pass (d:=4) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0410 Tilt.data_ok
    Face0410.readyL Face0410.readyR
    EdenSeven.R04100.complete EdenSeven.Reprice.Bill04100.checked

theorem done0410 : Claims Tilt.profit Tilt.tilt 4 1 0 :=
  one_claim full04100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0410
