import Q7SepFinish
import Q7RawFit0312
import Q7SStampA03120
import Q7SepOr03120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect03120 : ∃ rs, Rectangle 3 1 2 false rs :=
  instance_done (d:=3) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R03120.forest)
    (l:=EdenSeven.R03120.inkL) (r:=EdenSeven.R03120.inkR)
    (by decide +kernel) Raw.fitted0312 i03120L i03120R EdenSeven.R03120.complete
theorem done0312 : Account 3 1 2 :=
  separate Raw.fitted0312 (by unfold shared; omega) rect03120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0312
