import Q7SepFinish
import Q7RawFit0421
import Q7SStampA04210
import Q7SepOr04210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04210 : ∃ rs, Rectangle 4 2 1 false rs :=
  instance_done (d:=4) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R04210.forest)
    (l:=EdenSeven.R04210.inkL) (r:=EdenSeven.R04210.inkR)
    (by decide +kernel) Raw.fitted0421 i04210L i04210R EdenSeven.R04210.complete
theorem done0421 : Account 4 2 1 :=
  separate Raw.fitted0421 (by unfold shared; omega) rect04210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0421
