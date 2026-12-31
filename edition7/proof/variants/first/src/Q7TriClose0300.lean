import Q7TriLink
import Q7TriSheet0300
import Q7RawFit0300
import Q7SStampA03000
import Q7TriSeal03000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03000 : Claim Tilt.profit Tilt.tilt 3 0 0 false :=
  pass (d:=3) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0300 Tilt.data_ok
    Face0300.readyL Face0300.readyR
    EdenSeven.R03000.complete EdenSeven.Reprice.Bill03000.checked

theorem done0300 : Claims Tilt.profit Tilt.tilt 3 0 0 :=
  one_claim full03000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0300
