import Q7SepFinish
import Q7RawFit0730
import Q7SStampA07300
import Q7SepOr07300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07300 : ∃ rs, Rectangle 7 3 0 false rs :=
  instance_done (d:=7) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R07300.forest)
    (l:=EdenSeven.R07300.inkL) (r:=EdenSeven.R07300.inkR)
    (by decide +kernel) Raw.fitted0730 i07300L i07300R EdenSeven.R07300.complete
theorem done0730 : Account 7 3 0 :=
  separate Raw.fitted0730 (by unfold shared; omega) rect07300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0730
