import Q7SepFinish
import Q7RawFit1232
import Q7SStampA12320
import Q7SepOr12320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12320 : ∃ rs, Rectangle 12 3 2 false rs :=
  instance_done (d:=12) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R12320.forest)
    (l:=EdenSeven.R12320.inkL) (r:=EdenSeven.R12320.inkR)
    (by decide +kernel) Raw.fitted1232 i12320L i12320R EdenSeven.R12320.complete
theorem done1232 : Account 12 3 2 :=
  separate Raw.fitted1232 (by unfold shared; omega) rect12320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1232
