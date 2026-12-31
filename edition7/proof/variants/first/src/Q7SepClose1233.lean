import Q7SepFinish
import Q7RawFit1233
import Q7SStampA12330
import Q7SepOr12330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12330 : ∃ rs, Rectangle 12 3 3 false rs :=
  instance_done (d:=12) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R12330.forest)
    (l:=EdenSeven.R12330.inkL) (r:=EdenSeven.R12330.inkR)
    (by decide +kernel) Raw.fitted1233 i12330L i12330R EdenSeven.R12330.complete
theorem done1233 : Account 12 3 3 :=
  separate Raw.fitted1233 (by unfold shared; omega) rect12330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1233
