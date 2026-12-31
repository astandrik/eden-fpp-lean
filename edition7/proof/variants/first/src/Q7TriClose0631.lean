import Q7TriLink
import Q7TriSheet0631
import Q7RawFit0631
import Q7SStampA06310
import Q7TriSeal06310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06310 : Claim Tilt.profit Tilt.tilt 6 3 1 false :=
  pass (d:=6) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0631 Tilt.data_ok
    Face0631.readyL Face0631.readyR
    EdenSeven.R06310.complete EdenSeven.Reprice.Bill06310.checked

theorem done0631 : Claims Tilt.profit Tilt.tilt 6 3 1 :=
  one_claim full06310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0631
