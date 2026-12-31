import Q7SepFinish
import Q7RawFit1013
import Q7SStampA10130
import Q7SepOr10130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10130 : ∃ rs, Rectangle 10 1 3 false rs :=
  instance_done (d:=10) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R10130.forest)
    (l:=EdenSeven.R10130.inkL) (r:=EdenSeven.R10130.inkR)
    (by decide +kernel) Raw.fitted1013 i10130L i10130R EdenSeven.R10130.complete
theorem done1013 : Account 10 1 3 :=
  separate Raw.fitted1013 (by unfold shared; omega) rect10130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1013
