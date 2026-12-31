import Q7SepFinish
import Q7RawFit1123
import Q7SStampA11230
import Q7SepOr11230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11230 : ∃ rs, Rectangle 11 2 3 false rs :=
  instance_done (d:=11) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R11230.forest)
    (l:=EdenSeven.R11230.inkL) (r:=EdenSeven.R11230.inkR)
    (by decide +kernel) Raw.fitted1123 i11230L i11230R EdenSeven.R11230.complete
theorem done1123 : Account 11 2 3 :=
  separate Raw.fitted1123 (by unfold shared; omega) rect11230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1123
