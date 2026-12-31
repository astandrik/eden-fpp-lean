import Q7SepFinish
import Q7RawFit1033
import Q7SStampA10330
import Q7SepOr10330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10330 : ∃ rs, Rectangle 10 3 3 false rs :=
  instance_done (d:=10) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R10330.forest)
    (l:=EdenSeven.R10330.inkL) (r:=EdenSeven.R10330.inkR)
    (by decide +kernel) Raw.fitted1033 i10330L i10330R EdenSeven.R10330.complete
theorem done1033 : Account 10 3 3 :=
  separate Raw.fitted1033 (by unfold shared; omega) rect10330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1033
