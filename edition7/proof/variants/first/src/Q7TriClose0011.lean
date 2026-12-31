import Q7TriLink
import Q7TriSheet0011
import Q7RawFit0011
import Q7SStampA00110
import Q7TriSeal00110
import Q7SStampA00111
import Q7TriSeal00111

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00110 : Claim Tilt.profit Tilt.tilt 0 1 1 false :=
  pass (d:=0) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0011 Tilt.data_ok
    Face0011.readyL Face0011.readyR
    EdenSeven.R00110.complete EdenSeven.Reprice.Bill00110.checked

theorem full00111 : Claim Tilt.profit Tilt.tilt 0 1 1 true :=
  pass (d:=0) (m:=1) (n:=1) (g:=true)
    (by decide +kernel) Raw.fitted0011 Tilt.data_ok
    Face0011.readyL Face0011.readyR
    EdenSeven.R00111.complete EdenSeven.Reprice.Bill00111.checked

theorem done0011 : Claims Tilt.profit Tilt.tilt 0 1 1 :=
  two_claims full00110 full00111

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0011
