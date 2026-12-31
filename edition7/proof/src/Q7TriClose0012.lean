import Q7TriLink
import Q7TriSheet0012
import Q7RawFit0012
import Q7SStampA00120
import Q7TriSeal00120
import Q7SStampA00121
import Q7TriSeal00121

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00120 : Claim Tilt.profit Tilt.tilt 0 1 2 false :=
  pass (d:=0) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0012 Tilt.data_ok
    Face0012.readyL Face0012.readyR
    EdenSeven.R00120.rightSeal EdenSeven.Reprice.Bill00120.checked

theorem full00121 : Claim Tilt.profit Tilt.tilt 0 1 2 true :=
  pass (d:=0) (m:=1) (n:=2) (g:=true)
    (by decide +kernel) Raw.fitted0012 Tilt.data_ok
    Face0012.readyL Face0012.readyR
    EdenSeven.R00121.rightSeal EdenSeven.Reprice.Bill00121.checked

theorem done0012 : Size 0 1 2 ∧ Claims Tilt.profit Tilt.tilt 0 1 2 :=
  ⟨boxSize Raw.fitted0012, two_claims full00120 full00121⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0012
