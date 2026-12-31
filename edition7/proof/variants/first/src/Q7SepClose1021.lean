import Q7SepFinish
import Q7RawFit1021
import Q7SStampA10210
import Q7SepOr10210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10210 : ∃ rs, Rectangle 10 2 1 false rs :=
  instance_done (d:=10) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R10210.forest)
    (l:=EdenSeven.R10210.inkL) (r:=EdenSeven.R10210.inkR)
    (by decide +kernel) Raw.fitted1021 i10210L i10210R EdenSeven.R10210.complete
theorem done1021 : Account 10 2 1 :=
  separate Raw.fitted1021 (by unfold shared; omega) rect10210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1021
