import Q7SepFinish
import Q7RawFit1230
import Q7SStampA12300
import Q7SepOr12300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12300 : ∃ rs, Rectangle 12 3 0 false rs :=
  instance_done (d:=12) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R12300.forest)
    (l:=EdenSeven.R12300.inkL) (r:=EdenSeven.R12300.inkR)
    (by decide +kernel) Raw.fitted1230 i12300L i12300R EdenSeven.R12300.complete
theorem done1230 : Account 12 3 0 :=
  separate Raw.fitted1230 (by unfold shared; omega) rect12300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1230
