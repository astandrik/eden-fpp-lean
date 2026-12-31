import Q7TriLink
import Q7TriSheet0301
import Q7RawFit0301
import Q7SStampA03010
import Q7TriSeal03010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03010 : Claim Tilt.profit Tilt.tilt 3 0 1 false :=
  pass (d:=3) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0301 Tilt.data_ok
    Face0301.readyL Face0301.readyR
    EdenSeven.R03010.complete EdenSeven.Reprice.Bill03010.checked

theorem done0301 : Claims Tilt.profit Tilt.tilt 3 0 1 :=
  one_claim full03010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0301
