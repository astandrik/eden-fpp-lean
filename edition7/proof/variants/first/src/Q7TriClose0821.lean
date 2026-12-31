import Q7TriLink
import Q7TriSheet0821
import Q7RawFit0821
import Q7SStampA08210
import Q7TriSeal08210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08210 : Claim Tilt.profit Tilt.tilt 8 2 1 false :=
  pass (d:=8) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0821 Tilt.data_ok
    Face0821.readyL Face0821.readyR
    EdenSeven.R08210.complete EdenSeven.Reprice.Bill08210.checked

theorem done0821 : Claims Tilt.profit Tilt.tilt 8 2 1 :=
  one_claim full08210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0821
