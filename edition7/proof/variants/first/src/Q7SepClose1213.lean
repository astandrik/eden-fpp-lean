import Q7SepFinish
import Q7RawFit1213
import Q7SStampA12130
import Q7SepOr12130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12130 : ∃ rs, Rectangle 12 1 3 false rs :=
  instance_done (d:=12) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R12130.forest)
    (l:=EdenSeven.R12130.inkL) (r:=EdenSeven.R12130.inkR)
    (by decide +kernel) Raw.fitted1213 i12130L i12130R EdenSeven.R12130.complete
theorem done1213 : Account 12 1 3 :=
  separate Raw.fitted1213 (by unfold shared; omega) rect12130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1213
