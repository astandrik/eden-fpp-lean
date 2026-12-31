import Q7SepFinish
import Q7RawFit0330
import Q7SStampA03300
import Q7SepOr03300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03300 : ∃ rs, Rectangle 3 3 0 false rs :=
  instance_done (d:=3) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R03300.forest)
    (l:=EdenSeven.R03300.inkL) (r:=EdenSeven.R03300.inkR)
    (by decide +kernel) Raw.fitted0330 i03300L i03300R EdenSeven.R03300.complete
theorem done0330 : Account 3 3 0 :=
  separate Raw.fitted0330 (by unfold shared; omega) rect03300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0330
