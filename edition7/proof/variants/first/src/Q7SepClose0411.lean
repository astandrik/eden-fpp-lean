import Q7SepFinish
import Q7RawFit0411
import Q7SStampA04110
import Q7SepOr04110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04110 : ∃ rs, Rectangle 4 1 1 false rs :=
  instance_done (d:=4) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R04110.forest)
    (l:=EdenSeven.R04110.inkL) (r:=EdenSeven.R04110.inkR)
    (by decide +kernel) Raw.fitted0411 i04110L i04110R EdenSeven.R04110.complete
theorem done0411 : Account 4 1 1 :=
  separate Raw.fitted0411 (by unfold shared; omega) rect04110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0411
