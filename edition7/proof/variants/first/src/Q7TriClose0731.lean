import Q7TriLink
import Q7TriSheet0731
import Q7RawFit0731
import Q7SStampA07310
import Q7TriSeal07310

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07310 : Claim Tilt.profit Tilt.tilt 7 3 1 false :=
  pass (d:=7) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0731 Tilt.data_ok
    Face0731.readyL Face0731.readyR
    EdenSeven.R07310.complete EdenSeven.Reprice.Bill07310.checked

theorem done0731 : Claims Tilt.profit Tilt.tilt 7 3 1 :=
  one_claim full07310 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0731
