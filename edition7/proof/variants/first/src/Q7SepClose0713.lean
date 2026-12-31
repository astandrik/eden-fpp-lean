import Q7SepFinish
import Q7RawFit0713
import Q7SStampA07130
import Q7SepOr07130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07130 : ∃ rs, Rectangle 7 1 3 false rs :=
  instance_done (d:=7) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R07130.forest)
    (l:=EdenSeven.R07130.inkL) (r:=EdenSeven.R07130.inkR)
    (by decide +kernel) Raw.fitted0713 i07130L i07130R EdenSeven.R07130.complete
theorem done0713 : Account 7 1 3 :=
  separate Raw.fitted0713 (by unfold shared; omega) rect07130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0713
