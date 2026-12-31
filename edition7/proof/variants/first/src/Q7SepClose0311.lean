import Q7SepFinish
import Q7RawFit0311
import Q7SStampA03110
import Q7SepOr03110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03110 : ∃ rs, Rectangle 3 1 1 false rs :=
  instance_done (d:=3) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R03110.forest)
    (l:=EdenSeven.R03110.inkL) (r:=EdenSeven.R03110.inkR)
    (by decide +kernel) Raw.fitted0311 i03110L i03110R EdenSeven.R03110.complete
theorem done0311 : Account 3 1 1 :=
  separate Raw.fitted0311 (by unfold shared; omega) rect03110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0311
