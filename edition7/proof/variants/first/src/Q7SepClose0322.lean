import Q7SepFinish
import Q7RawFit0322
import Q7SStampA03220
import Q7SepOr03220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03220 : ∃ rs, Rectangle 3 2 2 false rs :=
  instance_done (d:=3) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R03220.forest)
    (l:=EdenSeven.R03220.inkL) (r:=EdenSeven.R03220.inkR)
    (by decide +kernel) Raw.fitted0322 i03220L i03220R EdenSeven.R03220.complete
theorem done0322 : Account 3 2 2 :=
  separate Raw.fitted0322 (by unfold shared; omega) rect03220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0322
