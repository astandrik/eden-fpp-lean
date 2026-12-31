import Q7SepFinish
import Q7RawFit1231
import Q7SStampA12310
import Q7SepOr12310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12310 : ∃ rs, Rectangle 12 3 1 false rs :=
  instance_done (d:=12) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R12310.forest)
    (l:=EdenSeven.R12310.inkL) (r:=EdenSeven.R12310.inkR)
    (by decide +kernel) Raw.fitted1231 i12310L i12310R EdenSeven.R12310.complete
theorem done1231 : Account 12 3 1 :=
  separate Raw.fitted1231 (by unfold shared; omega) rect12310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1231
