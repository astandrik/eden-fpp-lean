import Q7SepFinish
import Q7RawFit0703
import Q7SStampA07030
import Q7SepOr07030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07030 : ∃ rs, Rectangle 7 0 3 false rs :=
  instance_done (d:=7) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R07030.forest)
    (l:=EdenSeven.R07030.inkL) (r:=EdenSeven.R07030.inkR)
    (by decide +kernel) Raw.fitted0703 i07030L i07030R EdenSeven.R07030.complete
theorem done0703 : Account 7 0 3 :=
  separate Raw.fitted0703 (by unfold shared; omega) rect07030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0703
