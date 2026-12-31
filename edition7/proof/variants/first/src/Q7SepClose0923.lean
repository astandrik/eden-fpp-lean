import Q7SepFinish
import Q7RawFit0923
import Q7SStampA09230
import Q7SepOr09230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09230 : ∃ rs, Rectangle 9 2 3 false rs :=
  instance_done (d:=9) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R09230.forest)
    (l:=EdenSeven.R09230.inkL) (r:=EdenSeven.R09230.inkR)
    (by decide +kernel) Raw.fitted0923 i09230L i09230R EdenSeven.R09230.complete
theorem done0923 : Account 9 2 3 :=
  separate Raw.fitted0923 (by unfold shared; omega) rect09230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0923
