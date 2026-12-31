import Q7TriLink
import Q7TriSheet0730
import Q7RawFit0730
import Q7SStampA07300
import Q7TriSeal07300

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07300 : Claim Tilt.profit Tilt.tilt 7 3 0 false :=
  pass (d:=7) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0730 Tilt.data_ok
    Face0730.readyL Face0730.readyR
    EdenSeven.R07300.complete EdenSeven.Reprice.Bill07300.checked

theorem done0730 : Claims Tilt.profit Tilt.tilt 7 3 0 :=
  one_claim full07300 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0730
