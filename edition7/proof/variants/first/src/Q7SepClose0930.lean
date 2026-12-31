import Q7SepFinish
import Q7RawFit0930
import Q7SStampA09300
import Q7SepOr09300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09300 : ∃ rs, Rectangle 9 3 0 false rs :=
  instance_done (d:=9) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R09300.forest)
    (l:=EdenSeven.R09300.inkL) (r:=EdenSeven.R09300.inkR)
    (by decide +kernel) Raw.fitted0930 i09300L i09300R EdenSeven.R09300.complete
theorem done0930 : Account 9 3 0 :=
  separate Raw.fitted0930 (by unfold shared; omega) rect09300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0930
