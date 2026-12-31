import Q7TriLink
import Q7TriSheet0812
import Q7RawFit0812
import Q7SStampA08120
import Q7TriSeal08120

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08120 : Claim Tilt.profit Tilt.tilt 8 1 2 false :=
  pass (d:=8) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0812 Tilt.data_ok
    Face0812.readyL Face0812.readyR
    EdenSeven.R08120.complete EdenSeven.Reprice.Bill08120.checked

theorem done0812 : Claims Tilt.profit Tilt.tilt 8 1 2 :=
  one_claim full08120 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0812
