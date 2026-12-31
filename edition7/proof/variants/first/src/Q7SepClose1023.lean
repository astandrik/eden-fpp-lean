import Q7SepFinish
import Q7RawFit1023
import Q7SStampA10230
import Q7SepOr10230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10230 : ∃ rs, Rectangle 10 2 3 false rs :=
  instance_done (d:=10) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R10230.forest)
    (l:=EdenSeven.R10230.inkL) (r:=EdenSeven.R10230.inkR)
    (by decide +kernel) Raw.fitted1023 i10230L i10230R EdenSeven.R10230.complete
theorem done1023 : Account 10 2 3 :=
  separate Raw.fitted1023 (by unfold shared; omega) rect10230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1023
