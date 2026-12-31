import Q7SepFinish
import Q7RawFit0123
import Q7SStampA01230
import Q7SepOr01230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01230 : ∃ rs, Rectangle 1 2 3 false rs :=
  instance_done (d:=1) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R01230.forest)
    (l:=EdenSeven.R01230.inkL) (r:=EdenSeven.R01230.inkR)
    (by decide +kernel) Raw.fitted0123 i01230L i01230R EdenSeven.R01230.complete
theorem done0123 : Account 1 2 3 :=
  separate Raw.fitted0123 (by unfold shared; omega) rect01230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0123
