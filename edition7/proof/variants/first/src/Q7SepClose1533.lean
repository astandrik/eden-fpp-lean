import Q7SepFinish
import Q7RawFit1533
import Q7SStampA15330
import Q7SepOr15330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15330 : ∃ rs, Rectangle 15 3 3 false rs :=
  instance_done (d:=15) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R15330.forest)
    (l:=EdenSeven.R15330.inkL) (r:=EdenSeven.R15330.inkR)
    (by decide +kernel) Raw.fitted1533 i15330L i15330R EdenSeven.R15330.complete
theorem done1533 : Account 15 3 3 :=
  separate Raw.fitted1533 (by unfold shared; omega) rect15330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1533
