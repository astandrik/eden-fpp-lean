import Q7TriLink
import Q7TriSheet0700
import Q7RawFit0700
import Q7SStampA07000
import Q7TriSeal07000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full07000 : Claim Tilt.profit Tilt.tilt 7 0 0 false :=
  pass (d:=7) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0700 Tilt.data_ok
    Face0700.readyL Face0700.readyR
    EdenSeven.R07000.complete EdenSeven.Reprice.Bill07000.checked

theorem done0700 : Claims Tilt.profit Tilt.tilt 7 0 0 :=
  one_claim full07000 (by unfold shared; omega)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0700
