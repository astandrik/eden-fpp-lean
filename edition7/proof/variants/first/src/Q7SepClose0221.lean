import Q7SepFinish
import Q7RawFit0221
import Q7SStampA02210
import Q7SepOr02210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02210 : ∃ rs, Rectangle 2 2 1 false rs :=
  instance_done (d:=2) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R02210.forest)
    (l:=EdenSeven.R02210.inkL) (r:=EdenSeven.R02210.inkR)
    (by decide +kernel) Raw.fitted0221 i02210L i02210R EdenSeven.R02210.complete
theorem done0221 : Account 2 2 1 :=
  separate Raw.fitted0221 (by unfold shared; omega) rect02210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0221
