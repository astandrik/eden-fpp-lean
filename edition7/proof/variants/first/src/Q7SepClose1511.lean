import Q7SepFinish
import Q7RawFit1511
import Q7SStampA15110
import Q7SepOr15110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15110 : ∃ rs, Rectangle 15 1 1 false rs :=
  instance_done (d:=15) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R15110.forest)
    (l:=EdenSeven.R15110.inkL) (r:=EdenSeven.R15110.inkR)
    (by decide +kernel) Raw.fitted1511 i15110L i15110R EdenSeven.R15110.complete
theorem done1511 : Account 15 1 1 :=
  separate Raw.fitted1511 (by unfold shared; omega) rect15110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1511
