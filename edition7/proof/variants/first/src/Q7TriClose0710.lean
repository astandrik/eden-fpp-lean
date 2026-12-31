import Q7TriLink
import Q7TriSheet0710
import Q7RawFit0710
import Q7SStampA07100
import Q7TriSeal07100

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07100 : Claim Tilt.profit Tilt.tilt 7 1 0 false :=
  pass (d:=7) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0710 Tilt.data_ok
    Face0710.readyL Face0710.readyR
    EdenSeven.R07100.complete EdenSeven.Reprice.Bill07100.checked

theorem done0710 : Claims Tilt.profit Tilt.tilt 7 1 0 :=
  one_claim full07100 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0710
