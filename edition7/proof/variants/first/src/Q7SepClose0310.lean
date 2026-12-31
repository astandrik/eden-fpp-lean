import Q7SepFinish
import Q7RawFit0310
import Q7SStampA03100
import Q7SepOr03100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03100 : ∃ rs, Rectangle 3 1 0 false rs :=
  instance_done (d:=3) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R03100.forest)
    (l:=EdenSeven.R03100.inkL) (r:=EdenSeven.R03100.inkR)
    (by decide +kernel) Raw.fitted0310 i03100L i03100R EdenSeven.R03100.complete
theorem done0310 : Account 3 1 0 :=
  separate Raw.fitted0310 (by unfold shared; omega) rect03100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0310
