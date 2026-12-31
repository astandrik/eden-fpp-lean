import Q7SepFinish
import Q7RawFit1131
import Q7SStampA11310
import Q7SepOr11310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11310 : ∃ rs, Rectangle 11 3 1 false rs :=
  instance_done (d:=11) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R11310.forest)
    (l:=EdenSeven.R11310.inkL) (r:=EdenSeven.R11310.inkR)
    (by decide +kernel) Raw.fitted1131 i11310L i11310R EdenSeven.R11310.complete
theorem done1131 : Account 11 3 1 :=
  separate Raw.fitted1131 (by unfold shared; omega) rect11310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1131
