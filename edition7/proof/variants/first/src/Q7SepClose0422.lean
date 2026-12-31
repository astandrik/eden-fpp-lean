import Q7SepFinish
import Q7RawFit0422
import Q7SStampA04220
import Q7SepOr04220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04220 : ∃ rs, Rectangle 4 2 2 false rs :=
  instance_done (d:=4) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R04220.forest)
    (l:=EdenSeven.R04220.inkL) (r:=EdenSeven.R04220.inkR)
    (by decide +kernel) Raw.fitted0422 i04220L i04220R EdenSeven.R04220.complete
theorem done0422 : Account 4 2 2 :=
  separate Raw.fitted0422 (by unfold shared; omega) rect04220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0422
