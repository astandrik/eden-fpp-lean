import Q7TriLink
import Q7TriSheet0101
import Q7RawFit0101
import Q7SStampA01010
import Q7TriSeal01010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01010 : Claim Tilt.profit Tilt.tilt 1 0 1 false :=
  pass (d:=1) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0101 Tilt.data_ok
    Face0101.readyL Face0101.readyR
    EdenSeven.R01010.complete EdenSeven.Reprice.Bill01010.checked

theorem done0101 : Claims Tilt.profit Tilt.tilt 1 0 1 :=
  one_claim full01010 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0101
