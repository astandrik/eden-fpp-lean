import Q7SepFinish
import Q7RawFit0413
import Q7SStampA04130
import Q7SepOr04130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect04130 : ∃ rs, Rectangle 4 1 3 false rs :=
  instance_done (d:=4) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R04130.forest)
    (l:=EdenSeven.R04130.inkL) (r:=EdenSeven.R04130.inkR)
    (by decide +kernel) Raw.fitted0413 i04130L i04130R EdenSeven.R04130.complete
theorem done0413 : Account 4 1 3 :=
  separate Raw.fitted0413 (by unfold shared; omega) rect04130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0413
