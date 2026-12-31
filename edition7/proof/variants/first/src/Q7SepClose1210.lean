import Q7SepFinish
import Q7RawFit1210
import Q7SStampA12100
import Q7SepOr12100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect12100 : ∃ rs, Rectangle 12 1 0 false rs :=
  instance_done (d:=12) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R12100.forest)
    (l:=EdenSeven.R12100.inkL) (r:=EdenSeven.R12100.inkR)
    (by decide +kernel) Raw.fitted1210 i12100L i12100R EdenSeven.R12100.complete
theorem done1210 : Account 12 1 0 :=
  separate Raw.fitted1210 (by unfold shared; omega) rect12100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1210
