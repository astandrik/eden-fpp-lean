import Q7SepFinish
import Q7RawFit1223
import Q7SStampA12230
import Q7SepOr12230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12230 : ∃ rs, Rectangle 12 2 3 false rs :=
  instance_done (d:=12) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R12230.forest)
    (l:=EdenSeven.R12230.inkL) (r:=EdenSeven.R12230.inkR)
    (by decide +kernel) Raw.fitted1223 i12230L i12230R EdenSeven.R12230.complete
theorem done1223 : Account 12 2 3 :=
  separate Raw.fitted1223 (by unfold shared; omega) rect12230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1223
