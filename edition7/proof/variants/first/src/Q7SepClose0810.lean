import Q7SepFinish
import Q7RawFit0810
import Q7SStampA08100
import Q7SepOr08100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08100 : ∃ rs, Rectangle 8 1 0 false rs :=
  instance_done (d:=8) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R08100.forest)
    (l:=EdenSeven.R08100.inkL) (r:=EdenSeven.R08100.inkR)
    (by decide +kernel) Raw.fitted0810 i08100L i08100R EdenSeven.R08100.complete
theorem done0810 : Account 8 1 0 :=
  separate Raw.fitted0810 (by unfold shared; omega) rect08100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0810
