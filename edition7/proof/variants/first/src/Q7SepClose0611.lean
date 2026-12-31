import Q7SepFinish
import Q7RawFit0611
import Q7SStampA06110
import Q7SepOr06110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06110 : ∃ rs, Rectangle 6 1 1 false rs :=
  instance_done (d:=6) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R06110.forest)
    (l:=EdenSeven.R06110.inkL) (r:=EdenSeven.R06110.inkR)
    (by decide +kernel) Raw.fitted0611 i06110L i06110R EdenSeven.R06110.complete
theorem done0611 : Account 6 1 1 :=
  separate Raw.fitted0611 (by unfold shared; omega) rect06110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0611
