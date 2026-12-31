import Q7SepFinish
import Q7RawFit0323
import Q7SStampA03230
import Q7SepOr03230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03230 : ∃ rs, Rectangle 3 2 3 false rs :=
  instance_done (d:=3) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R03230.forest)
    (l:=EdenSeven.R03230.inkL) (r:=EdenSeven.R03230.inkR)
    (by decide +kernel) Raw.fitted0323 i03230L i03230R EdenSeven.R03230.complete
theorem done0323 : Account 3 2 3 :=
  separate Raw.fitted0323 (by unfold shared; omega) rect03230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0323
