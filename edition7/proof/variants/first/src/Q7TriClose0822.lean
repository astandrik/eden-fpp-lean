import Q7TriLink
import Q7TriSheet0822
import Q7RawFit0822
import Q7SStampA08220
import Q7TriSeal08220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08220 : Claim Tilt.profit Tilt.tilt 8 2 2 false :=
  pass (d:=8) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0822 Tilt.data_ok
    Face0822.readyL Face0822.readyR
    EdenSeven.R08220.complete EdenSeven.Reprice.Bill08220.checked

theorem done0822 : Claims Tilt.profit Tilt.tilt 8 2 2 :=
  one_claim full08220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0822
