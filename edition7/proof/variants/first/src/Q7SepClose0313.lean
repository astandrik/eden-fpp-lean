import Q7SepFinish
import Q7RawFit0313
import Q7SStampA03130
import Q7SepOr03130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03130 : ∃ rs, Rectangle 3 1 3 false rs :=
  instance_done (d:=3) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R03130.forest)
    (l:=EdenSeven.R03130.inkL) (r:=EdenSeven.R03130.inkR)
    (by decide +kernel) Raw.fitted0313 i03130L i03130R EdenSeven.R03130.complete
theorem done0313 : Account 3 1 3 :=
  separate Raw.fitted0313 (by unfold shared; omega) rect03130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0313
