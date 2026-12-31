import Q7SepFinish
import Q7RawFit1221
import Q7SStampA12210
import Q7SepOr12210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12210 : ∃ rs, Rectangle 12 2 1 false rs :=
  instance_done (d:=12) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R12210.forest)
    (l:=EdenSeven.R12210.inkL) (r:=EdenSeven.R12210.inkR)
    (by decide +kernel) Raw.fitted1221 i12210L i12210R EdenSeven.R12210.complete
theorem done1221 : Account 12 2 1 :=
  separate Raw.fitted1221 (by unfold shared; omega) rect12210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1221
