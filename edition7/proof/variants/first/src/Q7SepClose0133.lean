import Q7SepFinish
import Q7RawFit0133
import Q7SStampA01330
import Q7SepOr01330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01330 : ∃ rs, Rectangle 1 3 3 false rs :=
  instance_done (d:=1) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R01330.forest)
    (l:=EdenSeven.R01330.inkL) (r:=EdenSeven.R01330.inkR)
    (by decide +kernel) Raw.fitted0133 i01330L i01330R EdenSeven.R01330.complete
theorem done0133 : Account 1 3 3 :=
  separate Raw.fitted0133 (by unfold shared; omega) rect01330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0133
