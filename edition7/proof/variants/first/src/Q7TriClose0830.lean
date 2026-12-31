import Q7TriLink
import Q7TriSheet0830
import Q7RawFit0830
import Q7SStampA08300
import Q7TriSeal08300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08300 : Claim Tilt.profit Tilt.tilt 8 3 0 false :=
  pass (d:=8) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0830 Tilt.data_ok
    Face0830.readyL Face0830.readyR
    EdenSeven.R08300.complete EdenSeven.Reprice.Bill08300.checked

theorem done0830 : Claims Tilt.profit Tilt.tilt 8 3 0 :=
  one_claim full08300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0830
