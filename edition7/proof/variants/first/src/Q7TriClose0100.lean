import Q7TriLink
import Q7TriSheet0100
import Q7RawFit0100
import Q7SStampA01000
import Q7TriSeal01000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01000 : Claim Tilt.profit Tilt.tilt 1 0 0 false :=
  pass (d:=1) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0100 Tilt.data_ok
    Face0100.readyL Face0100.readyR
    EdenSeven.R01000.complete EdenSeven.Reprice.Bill01000.checked

theorem done0100 : Claims Tilt.profit Tilt.tilt 1 0 0 :=
  one_claim full01000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0100
