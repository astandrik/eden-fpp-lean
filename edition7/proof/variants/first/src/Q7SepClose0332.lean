import Q7SepFinish
import Q7RawFit0332
import Q7SStampA03320
import Q7SepOr03320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03320 : ∃ rs, Rectangle 3 3 2 false rs :=
  instance_done (d:=3) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R03320.forest)
    (l:=EdenSeven.R03320.inkL) (r:=EdenSeven.R03320.inkR)
    (by decide +kernel) Raw.fitted0332 i03320L i03320R EdenSeven.R03320.complete
theorem done0332 : Account 3 3 2 :=
  separate Raw.fitted0332 (by unfold shared; omega) rect03320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0332
