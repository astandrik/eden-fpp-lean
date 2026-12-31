import Q7SepFinish
import Q7RawFit1513
import Q7SStampA15130
import Q7SepOr15130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15130 : ∃ rs, Rectangle 15 1 3 false rs :=
  instance_done (d:=15) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R15130.forest)
    (l:=EdenSeven.R15130.inkL) (r:=EdenSeven.R15130.inkR)
    (by decide +kernel) Raw.fitted1513 i15130L i15130R EdenSeven.R15130.complete
theorem done1513 : Account 15 1 3 :=
  separate Raw.fitted1513 (by unfold shared; omega) rect15130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1513
