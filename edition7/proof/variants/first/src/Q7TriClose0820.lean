import Q7TriLink
import Q7TriSheet0820
import Q7RawFit0820
import Q7SStampA08200
import Q7TriSeal08200

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08200 : Claim Tilt.profit Tilt.tilt 8 2 0 false :=
  pass (d:=8) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0820 Tilt.data_ok
    Face0820.readyL Face0820.readyR
    EdenSeven.R08200.complete EdenSeven.Reprice.Bill08200.checked

theorem done0820 : Claims Tilt.profit Tilt.tilt 8 2 0 :=
  one_claim full08200 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0820
