import Q7SepFinish
import Q7RawFit0430
import Q7SStampA04300
import Q7SepOr04300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04300 : ∃ rs, Rectangle 4 3 0 false rs :=
  instance_done (d:=4) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R04300.forest)
    (l:=EdenSeven.R04300.inkL) (r:=EdenSeven.R04300.inkR)
    (by decide +kernel) Raw.fitted0430 i04300L i04300R EdenSeven.R04300.complete
theorem done0430 : Account 4 3 0 :=
  separate Raw.fitted0430 (by unfold shared; omega) rect04300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0430
