import Q7SepFinish
import Q7RawFit0303
import Q7SStampA03030
import Q7SepOr03030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03030 : ∃ rs, Rectangle 3 0 3 false rs :=
  instance_done (d:=3) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R03030.forest)
    (l:=EdenSeven.R03030.inkL) (r:=EdenSeven.R03030.inkR)
    (by decide +kernel) Raw.fitted0303 i03030L i03030R EdenSeven.R03030.complete
theorem done0303 : Account 3 0 3 :=
  separate Raw.fitted0303 (by unfold shared; omega) rect03030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0303
