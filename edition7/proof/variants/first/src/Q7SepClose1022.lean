import Q7SepFinish
import Q7RawFit1022
import Q7SStampA10220
import Q7SepOr10220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10220 : ∃ rs, Rectangle 10 2 2 false rs :=
  instance_done (d:=10) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R10220.forest)
    (l:=EdenSeven.R10220.inkL) (r:=EdenSeven.R10220.inkR)
    (by decide +kernel) Raw.fitted1022 i10220L i10220R EdenSeven.R10220.complete
theorem done1022 : Account 10 2 2 :=
  separate Raw.fitted1022 (by unfold shared; omega) rect10220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1022
