import Q7SepFinish
import Q7RawFit0822
import Q7SStampA08220
import Q7SepOr08220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08220 : ∃ rs, Rectangle 8 2 2 false rs :=
  instance_done (d:=8) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R08220.forest)
    (l:=EdenSeven.R08220.inkL) (r:=EdenSeven.R08220.inkR)
    (by decide +kernel) Raw.fitted0822 i08220L i08220R EdenSeven.R08220.complete
theorem done0822 : Account 8 2 2 :=
  separate Raw.fitted0822 (by unfold shared; omega) rect08220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0822
