import Q7SepFinish
import Q7RawFit0302
import Q7SStampA03020
import Q7SepOr03020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03020 : ∃ rs, Rectangle 3 0 2 false rs :=
  instance_done (d:=3) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R03020.forest)
    (l:=EdenSeven.R03020.inkL) (r:=EdenSeven.R03020.inkR)
    (by decide +kernel) Raw.fitted0302 i03020L i03020R EdenSeven.R03020.complete
theorem done0302 : Account 3 0 2 :=
  separate Raw.fitted0302 (by unfold shared; omega) rect03020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0302
