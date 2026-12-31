import Q7TriLink
import Q7TriSheet0721
import Q7RawFit0721
import Q7SStampA07210
import Q7TriSeal07210

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07210 : Claim Tilt.profit Tilt.tilt 7 2 1 false :=
  pass (d:=7) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0721 Tilt.data_ok
    Face0721.readyL Face0721.readyR
    EdenSeven.R07210.complete EdenSeven.Reprice.Bill07210.checked

theorem done0721 : Claims Tilt.profit Tilt.tilt 7 2 1 :=
  one_claim full07210 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0721
