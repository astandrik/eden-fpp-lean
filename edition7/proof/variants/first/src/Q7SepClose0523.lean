import Q7SepFinish
import Q7RawFit0523
import Q7SStampA05230
import Q7SepOr05230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05230 : ∃ rs, Rectangle 5 2 3 false rs :=
  instance_done (d:=5) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R05230.forest)
    (l:=EdenSeven.R05230.inkL) (r:=EdenSeven.R05230.inkR)
    (by decide +kernel) Raw.fitted0523 i05230L i05230R EdenSeven.R05230.complete
theorem done0523 : Account 5 2 3 :=
  separate Raw.fitted0523 (by unfold shared; omega) rect05230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0523
