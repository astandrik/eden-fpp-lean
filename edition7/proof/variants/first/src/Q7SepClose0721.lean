import Q7SepFinish
import Q7RawFit0721
import Q7SStampA07210
import Q7SepOr07210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07210 : ∃ rs, Rectangle 7 2 1 false rs :=
  instance_done (d:=7) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R07210.forest)
    (l:=EdenSeven.R07210.inkL) (r:=EdenSeven.R07210.inkR)
    (by decide +kernel) Raw.fitted0721 i07210L i07210R EdenSeven.R07210.complete
theorem done0721 : Account 7 2 1 :=
  separate Raw.fitted0721 (by unfold shared; omega) rect07210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0721
