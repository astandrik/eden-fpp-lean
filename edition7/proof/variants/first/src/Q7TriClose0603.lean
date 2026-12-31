import Q7TriLink
import Q7TriSheet0603
import Q7RawFit0603
import Q7SStampA06030
import Q7TriSeal06030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06030 : Claim Tilt.profit Tilt.tilt 6 0 3 false :=
  pass (d:=6) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0603 Tilt.data_ok
    Face0603.readyL Face0603.readyR
    EdenSeven.R06030.complete EdenSeven.Reprice.Bill06030.checked

theorem done0603 : Claims Tilt.profit Tilt.tilt 6 0 3 :=
  one_claim full06030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0603
