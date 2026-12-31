import Q7SepFinish
import Q7RawFit0433
import Q7SStampA04330
import Q7SepOr04330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04330 : ∃ rs, Rectangle 4 3 3 false rs :=
  instance_done (d:=4) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R04330.forest)
    (l:=EdenSeven.R04330.inkL) (r:=EdenSeven.R04330.inkR)
    (by decide +kernel) Raw.fitted0433 i04330L i04330R EdenSeven.R04330.complete
theorem done0433 : Account 4 3 3 :=
  separate Raw.fitted0433 (by unfold shared; omega) rect04330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0433
