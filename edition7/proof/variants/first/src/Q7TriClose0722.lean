import Q7TriLink
import Q7TriSheet0722
import Q7RawFit0722
import Q7SStampA07220
import Q7TriSeal07220

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07220 : Claim Tilt.profit Tilt.tilt 7 2 2 false :=
  pass (d:=7) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0722 Tilt.data_ok
    Face0722.readyL Face0722.readyR
    EdenSeven.R07220.complete EdenSeven.Reprice.Bill07220.checked

theorem done0722 : Claims Tilt.profit Tilt.tilt 7 2 2 :=
  one_claim full07220 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0722
