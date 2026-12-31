import Q7SepFinish
import Q7RawFit0121
import Q7SStampA01210
import Q7SepOr01210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01210 : ∃ rs, Rectangle 1 2 1 false rs :=
  instance_done (d:=1) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R01210.forest)
    (l:=EdenSeven.R01210.inkL) (r:=EdenSeven.R01210.inkR)
    (by decide +kernel) Raw.fitted0121 i01210L i01210R EdenSeven.R01210.complete
theorem done0121 : Account 1 2 1 :=
  separate Raw.fitted0121 (by unfold shared; omega) rect01210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0121
