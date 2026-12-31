import Q7TriLink
import Q7TriSheet1601
import Q7RawFit1601
import Q7SStamp16010
import Q7TriSeal16010

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16010 : Claim Tilt.profit Tilt.tilt 16 0 1 false :=
  pass (d:=16) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1601 Tilt.data_ok
    Face1601.readyL Face1601.readyR
    EdenSeven.R16010.rightSeal EdenSeven.Reprice.Bill16010.checked

theorem done1601 : Size 16 0 1 ∧ Claims Tilt.profit Tilt.tilt 16 0 1 :=
  ⟨boxSize Raw.fitted1601, one_claim full16010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1601
