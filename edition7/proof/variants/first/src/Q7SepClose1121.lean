import Q7SepFinish
import Q7RawFit1121
import Q7SStampA11210
import Q7SepOr11210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11210 : ∃ rs, Rectangle 11 2 1 false rs :=
  instance_done (d:=11) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R11210.forest)
    (l:=EdenSeven.R11210.inkL) (r:=EdenSeven.R11210.inkR)
    (by decide +kernel) Raw.fitted1121 i11210L i11210R EdenSeven.R11210.complete
theorem done1121 : Account 11 2 1 :=
  separate Raw.fitted1121 (by unfold shared; omega) rect11210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1121
