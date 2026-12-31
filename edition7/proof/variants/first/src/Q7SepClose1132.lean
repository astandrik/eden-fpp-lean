import Q7SepFinish
import Q7RawFit1132
import Q7SStampA11320
import Q7SepOr11320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11320 : ∃ rs, Rectangle 11 3 2 false rs :=
  instance_done (d:=11) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R11320.forest)
    (l:=EdenSeven.R11320.inkL) (r:=EdenSeven.R11320.inkR)
    (by decide +kernel) Raw.fitted1132 i11320L i11320R EdenSeven.R11320.complete
theorem done1132 : Account 11 3 2 :=
  separate Raw.fitted1132 (by unfold shared; omega) rect11320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1132
