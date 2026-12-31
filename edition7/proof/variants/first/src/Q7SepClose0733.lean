import Q7SepFinish
import Q7RawFit0733
import Q7SStampA07330
import Q7SepOr07330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07330 : ∃ rs, Rectangle 7 3 3 false rs :=
  instance_done (d:=7) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R07330.forest)
    (l:=EdenSeven.R07330.inkL) (r:=EdenSeven.R07330.inkR)
    (by decide +kernel) Raw.fitted0733 i07330L i07330R EdenSeven.R07330.complete
theorem done0733 : Account 7 3 3 :=
  separate Raw.fitted0733 (by unfold shared; omega) rect07330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0733
