import Q7SepFinish
import Q7RawFit0320
import Q7SStampA03200
import Q7SepOr03200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03200 : ∃ rs, Rectangle 3 2 0 false rs :=
  instance_done (d:=3) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R03200.forest)
    (l:=EdenSeven.R03200.inkL) (r:=EdenSeven.R03200.inkR)
    (by decide +kernel) Raw.fitted0320 i03200L i03200R EdenSeven.R03200.complete
theorem done0320 : Account 3 2 0 :=
  separate Raw.fitted0320 (by unfold shared; omega) rect03200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0320
