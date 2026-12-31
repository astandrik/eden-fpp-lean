import Q7SepFinish
import Q7RawFit0630
import Q7SStampA06300
import Q7SepOr06300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect06300 : ∃ rs, Rectangle 6 3 0 false rs :=
  instance_done (d:=6) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R06300.forest)
    (l:=EdenSeven.R06300.inkL) (r:=EdenSeven.R06300.inkR)
    (by decide +kernel) Raw.fitted0630 i06300L i06300R EdenSeven.R06300.complete
theorem done0630 : Account 6 3 0 :=
  separate Raw.fitted0630 (by unfold shared; omega) rect06300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0630
