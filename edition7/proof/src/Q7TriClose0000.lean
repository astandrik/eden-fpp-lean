import Q7TriLink
import Q7TriSheet0000
import Q7RawFit0000
import Q7SStamp00000
import Q7TriSeal00000

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00000 : Claim Tilt.profit Tilt.tilt 0 0 0 false :=
  pass (d:=0) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0000 Tilt.data_ok
    Face0000.readyL Face0000.readyR
    EdenSeven.R00000.rightSeal EdenSeven.Reprice.Bill00000.checked

theorem done0000 : Size 0 0 0 ∧ Claims Tilt.profit Tilt.tilt 0 0 0 :=
  ⟨boxSize Raw.fitted0000, one_claim full00000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0000
