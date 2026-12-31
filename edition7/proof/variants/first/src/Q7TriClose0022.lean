import Q7TriLink
import Q7TriSheet0022
import Q7RawFit0022
import Q7SStampA00220
import Q7TriSeal00220
import Q7SStampA00221
import Q7TriSeal00221

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00220 : Claim Tilt.profit Tilt.tilt 0 2 2 false :=
  pass (d:=0) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0022 Tilt.data_ok
    Face0022.readyL Face0022.readyR
    EdenSeven.R00220.complete EdenSeven.Reprice.Bill00220.checked

theorem full00221 : Claim Tilt.profit Tilt.tilt 0 2 2 true :=
  pass (d:=0) (m:=2) (n:=2) (g:=true)
    (by decide +kernel) Raw.fitted0022 Tilt.data_ok
    Face0022.readyL Face0022.readyR
    EdenSeven.R00221.complete EdenSeven.Reprice.Bill00221.checked

theorem done0022 : Claims Tilt.profit Tilt.tilt 0 2 2 :=
  two_claims full00220 full00221

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0022
