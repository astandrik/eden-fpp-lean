import Q7SepFinish
import Q7RawFit0921
import Q7SStampA09210
import Q7SepOr09210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09210 : ∃ rs, Rectangle 9 2 1 false rs :=
  instance_done (d:=9) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R09210.forest)
    (l:=EdenSeven.R09210.inkL) (r:=EdenSeven.R09210.inkR)
    (by decide +kernel) Raw.fitted0921 i09210L i09210R EdenSeven.R09210.complete
theorem done0921 : Account 9 2 1 :=
  separate Raw.fitted0921 (by unfold shared; omega) rect09210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0921
