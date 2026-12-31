import Q7SepFinish
import Q7RawFit0731
import Q7SStampA07310
import Q7SepOr07310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07310 : ∃ rs, Rectangle 7 3 1 false rs :=
  instance_done (d:=7) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R07310.forest)
    (l:=EdenSeven.R07310.inkL) (r:=EdenSeven.R07310.inkR)
    (by decide +kernel) Raw.fitted0731 i07310L i07310R EdenSeven.R07310.complete
theorem done0731 : Account 7 3 1 :=
  separate Raw.fitted0731 (by unfold shared; omega) rect07310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0731
