import Q7SepFinish
import Q7RawFit1431
import Q7SStampA14310
import Q7SepOr14310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14310 : ∃ rs, Rectangle 14 3 1 false rs :=
  instance_done (d:=14) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R14310.forest)
    (l:=EdenSeven.R14310.inkL) (r:=EdenSeven.R14310.inkR)
    (by decide +kernel) Raw.fitted1431 i14310L i14310R EdenSeven.R14310.complete
theorem done1431 : Account 14 3 1 :=
  separate Raw.fitted1431 (by unfold shared; omega) rect14310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1431
