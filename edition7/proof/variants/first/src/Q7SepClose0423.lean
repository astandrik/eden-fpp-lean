import Q7SepFinish
import Q7RawFit0423
import Q7SStampA04230
import Q7SepOr04230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04230 : ∃ rs, Rectangle 4 2 3 false rs :=
  instance_done (d:=4) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R04230.forest)
    (l:=EdenSeven.R04230.inkL) (r:=EdenSeven.R04230.inkR)
    (by decide +kernel) Raw.fitted0423 i04230L i04230R EdenSeven.R04230.complete
theorem done0423 : Account 4 2 3 :=
  separate Raw.fitted0423 (by unfold shared; omega) rect04230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0423
