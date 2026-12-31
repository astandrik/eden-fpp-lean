import Q7TriLink
import Q7TriSheet0720
import Q7RawFit0720
import Q7SStampA07200
import Q7TriSeal07200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07200 : Claim Tilt.profit Tilt.tilt 7 2 0 false :=
  pass (d:=7) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0720 Tilt.data_ok
    Face0720.readyL Face0720.readyR
    EdenSeven.R07200.complete EdenSeven.Reprice.Bill07200.checked

theorem done0720 : Claims Tilt.profit Tilt.tilt 7 2 0 :=
  one_claim full07200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0720
