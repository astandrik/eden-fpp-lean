import Q7TriLink
import Q7TriSheet0632
import Q7RawFit0632
import Q7SStampA06320
import Q7TriSeal06320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06320 : Claim Tilt.profit Tilt.tilt 6 3 2 false :=
  pass (d:=6) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0632 Tilt.data_ok
    Face0632.readyL Face0632.readyR
    EdenSeven.R06320.complete EdenSeven.Reprice.Bill06320.checked

theorem done0632 : Claims Tilt.profit Tilt.tilt 6 3 2 :=
  one_claim full06320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0632
