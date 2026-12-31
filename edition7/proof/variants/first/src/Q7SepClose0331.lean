import Q7SepFinish
import Q7RawFit0331
import Q7SStampA03310
import Q7SepOr03310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03310 : ∃ rs, Rectangle 3 3 1 false rs :=
  instance_done (d:=3) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R03310.forest)
    (l:=EdenSeven.R03310.inkL) (r:=EdenSeven.R03310.inkR)
    (by decide +kernel) Raw.fitted0331 i03310L i03310R EdenSeven.R03310.complete
theorem done0331 : Account 3 3 1 :=
  separate Raw.fitted0331 (by unfold shared; omega) rect03310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0331
