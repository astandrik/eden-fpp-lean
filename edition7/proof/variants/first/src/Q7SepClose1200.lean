import Q7SepFinish
import Q7RawFit1200
import Q7SStampA12000
import Q7SepOr12000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12000 : ∃ rs, Rectangle 12 0 0 false rs :=
  instance_done (d:=12) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R12000.forest)
    (l:=EdenSeven.R12000.inkL) (r:=EdenSeven.R12000.inkR)
    (by decide +kernel) Raw.fitted1200 i12000L i12000R EdenSeven.R12000.complete
theorem done1200 : Account 12 0 0 :=
  separate Raw.fitted1200 (by unfold shared; omega) rect12000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1200
