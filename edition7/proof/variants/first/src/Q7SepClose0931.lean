import Q7SepFinish
import Q7RawFit0931
import Q7SStampA09310
import Q7SepOr09310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09310 : ∃ rs, Rectangle 9 3 1 false rs :=
  instance_done (d:=9) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R09310.forest)
    (l:=EdenSeven.R09310.inkL) (r:=EdenSeven.R09310.inkR)
    (by decide +kernel) Raw.fitted0931 i09310L i09310R EdenSeven.R09310.complete
theorem done0931 : Account 9 3 1 :=
  separate Raw.fitted0931 (by unfold shared; omega) rect09310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0931
