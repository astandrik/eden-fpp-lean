import Q7SepFinish
import Q7RawFit0333
import Q7SStampA03330
import Q7SepOr03330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03330 : ∃ rs, Rectangle 3 3 3 false rs :=
  instance_done (d:=3) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R03330.forest)
    (l:=EdenSeven.R03330.inkL) (r:=EdenSeven.R03330.inkR)
    (by decide +kernel) Raw.fitted0333 i03330L i03330R EdenSeven.R03330.complete
theorem done0333 : Account 3 3 3 :=
  separate Raw.fitted0333 (by unfold shared; omega) rect03330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0333
