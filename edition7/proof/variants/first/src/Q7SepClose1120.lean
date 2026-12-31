import Q7SepFinish
import Q7RawFit1120
import Q7SStampA11200
import Q7SepOr11200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11200 : ∃ rs, Rectangle 11 2 0 false rs :=
  instance_done (d:=11) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R11200.forest)
    (l:=EdenSeven.R11200.inkL) (r:=EdenSeven.R11200.inkR)
    (by decide +kernel) Raw.fitted1120 i11200L i11200R EdenSeven.R11200.complete
theorem done1120 : Account 11 2 0 :=
  separate Raw.fitted1120 (by unfold shared; omega) rect11200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1120
