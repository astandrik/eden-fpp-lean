import Q7SepFinish
import Q7RawFit1523
import Q7SStampA15230
import Q7SepOr15230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15230 : ∃ rs, Rectangle 15 2 3 false rs :=
  instance_done (d:=15) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R15230.forest)
    (l:=EdenSeven.R15230.inkL) (r:=EdenSeven.R15230.inkR)
    (by decide +kernel) Raw.fitted1523 i15230L i15230R EdenSeven.R15230.complete
theorem done1523 : Account 15 2 3 :=
  separate Raw.fitted1523 (by unfold shared; omega) rect15230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1523
