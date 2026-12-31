import Q7SepFinish
import Q7RawFit1211
import Q7SStampA12110
import Q7SepOr12110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12110 : ∃ rs, Rectangle 12 1 1 false rs :=
  instance_done (d:=12) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R12110.forest)
    (l:=EdenSeven.R12110.inkL) (r:=EdenSeven.R12110.inkR)
    (by decide +kernel) Raw.fitted1211 i12110L i12110R EdenSeven.R12110.complete
theorem done1211 : Account 12 1 1 :=
  separate Raw.fitted1211 (by unfold shared; omega) rect12110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1211
