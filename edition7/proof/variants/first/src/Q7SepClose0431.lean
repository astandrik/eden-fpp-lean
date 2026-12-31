import Q7SepFinish
import Q7RawFit0431
import Q7SStampA04310
import Q7SepOr04310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04310 : ∃ rs, Rectangle 4 3 1 false rs :=
  instance_done (d:=4) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R04310.forest)
    (l:=EdenSeven.R04310.inkL) (r:=EdenSeven.R04310.inkR)
    (by decide +kernel) Raw.fitted0431 i04310L i04310R EdenSeven.R04310.complete
theorem done0431 : Account 4 3 1 :=
  separate Raw.fitted0431 (by unfold shared; omega) rect04310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0431
