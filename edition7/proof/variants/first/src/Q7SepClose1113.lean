import Q7SepFinish
import Q7RawFit1113
import Q7SStampA11130
import Q7SepOr11130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11130 : ∃ rs, Rectangle 11 1 3 false rs :=
  instance_done (d:=11) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R11130.forest)
    (l:=EdenSeven.R11130.inkL) (r:=EdenSeven.R11130.inkR)
    (by decide +kernel) Raw.fitted1113 i11130L i11130R EdenSeven.R11130.complete
theorem done1113 : Account 11 1 3 :=
  separate Raw.fitted1113 (by unfold shared; omega) rect11130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1113
