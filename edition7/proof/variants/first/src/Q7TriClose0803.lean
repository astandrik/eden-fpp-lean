import Q7TriLink
import Q7TriSheet0803
import Q7RawFit0803
import Q7SStampA08030
import Q7TriSeal08030

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08030 : Claim Tilt.profit Tilt.tilt 8 0 3 false :=
  pass (d:=8) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0803 Tilt.data_ok
    Face0803.readyL Face0803.readyR
    EdenSeven.R08030.complete EdenSeven.Reprice.Bill08030.checked

theorem done0803 : Claims Tilt.profit Tilt.tilt 8 0 3 :=
  one_claim full08030 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0803
