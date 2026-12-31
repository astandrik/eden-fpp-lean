import Q7SepFinish
import Q7RawFit0321
import Q7SStampA03210
import Q7SepOr03210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03210 : ∃ rs, Rectangle 3 2 1 false rs :=
  instance_done (d:=3) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R03210.forest)
    (l:=EdenSeven.R03210.inkL) (r:=EdenSeven.R03210.inkR)
    (by decide +kernel) Raw.fitted0321 i03210L i03210R EdenSeven.R03210.complete
theorem done0321 : Account 3 2 1 :=
  separate Raw.fitted0321 (by unfold shared; omega) rect03210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0321
