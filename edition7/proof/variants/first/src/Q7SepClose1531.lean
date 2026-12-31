import Q7SepFinish
import Q7RawFit1531
import Q7SStampA15310
import Q7SepOr15310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15310 : ∃ rs, Rectangle 15 3 1 false rs :=
  instance_done (d:=15) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R15310.forest)
    (l:=EdenSeven.R15310.inkL) (r:=EdenSeven.R15310.inkR)
    (by decide +kernel) Raw.fitted1531 i15310L i15310R EdenSeven.R15310.complete
theorem done1531 : Account 15 3 1 :=
  separate Raw.fitted1531 (by unfold shared; omega) rect15310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1531
