import Q7SepFinish
import Q7RawFit0231
import Q7SStampA02310
import Q7SepOr02310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02310 : ∃ rs, Rectangle 2 3 1 false rs :=
  instance_done (d:=2) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R02310.forest)
    (l:=EdenSeven.R02310.inkL) (r:=EdenSeven.R02310.inkR)
    (by decide +kernel) Raw.fitted0231 i02310L i02310R EdenSeven.R02310.complete
theorem done0231 : Account 2 3 1 :=
  separate Raw.fitted0231 (by unfold shared; omega) rect02310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0231
