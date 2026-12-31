import Q7SepFinish
import Q7RawFit1011
import Q7SStampA10110
import Q7SepOr10110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10110 : ∃ rs, Rectangle 10 1 1 false rs :=
  instance_done (d:=10) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R10110.forest)
    (l:=EdenSeven.R10110.inkL) (r:=EdenSeven.R10110.inkR)
    (by decide +kernel) Raw.fitted1011 i10110L i10110R EdenSeven.R10110.complete
theorem done1011 : Account 10 1 1 :=
  separate Raw.fitted1011 (by unfold shared; omega) rect10110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1011
