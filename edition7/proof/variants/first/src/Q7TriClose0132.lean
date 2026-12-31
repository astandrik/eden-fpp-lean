import Q7TriLink
import Q7TriSheet0132
import Q7RawFit0132
import Q7SStampA01320
import Q7TriSeal01320

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01320 : Claim Tilt.profit Tilt.tilt 1 3 2 false :=
  pass (d:=1) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0132 Tilt.data_ok
    Face0132.readyL Face0132.readyR
    EdenSeven.R01320.complete EdenSeven.Reprice.Bill01320.checked

theorem done0132 : Claims Tilt.profit Tilt.tilt 1 3 2 :=
  one_claim full01320 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0132
