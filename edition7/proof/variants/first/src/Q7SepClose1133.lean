import Q7SepFinish
import Q7RawFit1133
import Q7SStampA11330
import Q7SepOr11330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11330 : ∃ rs, Rectangle 11 3 3 false rs :=
  instance_done (d:=11) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R11330.forest)
    (l:=EdenSeven.R11330.inkL) (r:=EdenSeven.R11330.inkR)
    (by decide +kernel) Raw.fitted1133 i11330L i11330R EdenSeven.R11330.complete
theorem done1133 : Account 11 3 3 :=
  separate Raw.fitted1133 (by unfold shared; omega) rect11330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1133
