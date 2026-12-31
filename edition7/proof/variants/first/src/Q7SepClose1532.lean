import Q7SepFinish
import Q7RawFit1532
import Q7SStampA15320
import Q7SepOr15320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15320 : ∃ rs, Rectangle 15 3 2 false rs :=
  instance_done (d:=15) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R15320.forest)
    (l:=EdenSeven.R15320.inkL) (r:=EdenSeven.R15320.inkR)
    (by decide +kernel) Raw.fitted1532 i15320L i15320R EdenSeven.R15320.complete
theorem done1532 : Account 15 3 2 :=
  separate Raw.fitted1532 (by unfold shared; omega) rect15320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1532
