import Q7SepFinish
import Q7RawFit0723
import Q7SStampA07230
import Q7SepOr07230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07230 : ∃ rs, Rectangle 7 2 3 false rs :=
  instance_done (d:=7) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R07230.forest)
    (l:=EdenSeven.R07230.inkL) (r:=EdenSeven.R07230.inkR)
    (by decide +kernel) Raw.fitted0723 i07230L i07230R EdenSeven.R07230.complete
theorem done0723 : Account 7 2 3 :=
  separate Raw.fitted0723 (by unfold shared; omega) rect07230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0723
