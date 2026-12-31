import Q7TriLink
import Q7TriSheet0122
import Q7RawFit0122
import Q7SStampA01220
import Q7TriSeal01220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01220 : Claim Tilt.profit Tilt.tilt 1 2 2 false :=
  pass (d:=1) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0122 Tilt.data_ok
    Face0122.readyL Face0122.readyR
    EdenSeven.R01220.complete EdenSeven.Reprice.Bill01220.checked

theorem done0122 : Claims Tilt.profit Tilt.tilt 1 2 2 :=
  one_claim full01220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0122
