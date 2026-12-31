import Q7SepFinish
import Q7RawFit1503
import Q7SStampA15030
import Q7SepOr15030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15030 : ∃ rs, Rectangle 15 0 3 false rs :=
  instance_done (d:=15) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R15030.forest)
    (l:=EdenSeven.R15030.inkL) (r:=EdenSeven.R15030.inkR)
    (by decide +kernel) Raw.fitted1503 i15030L i15030R EdenSeven.R15030.complete
theorem done1503 : Account 15 0 3 :=
  separate Raw.fitted1503 (by unfold shared; omega) rect15030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1503
