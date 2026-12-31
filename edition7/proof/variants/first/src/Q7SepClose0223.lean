import Q7SepFinish
import Q7RawFit0223
import Q7SStampA02230
import Q7SepOr02230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02230 : ∃ rs, Rectangle 2 2 3 false rs :=
  instance_done (d:=2) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R02230.forest)
    (l:=EdenSeven.R02230.inkL) (r:=EdenSeven.R02230.inkR)
    (by decide +kernel) Raw.fitted0223 i02230L i02230R EdenSeven.R02230.complete
theorem done0223 : Account 2 2 3 :=
  separate Raw.fitted0223 (by unfold shared; omega) rect02230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0223
