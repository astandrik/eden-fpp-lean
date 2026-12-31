import Q7SepFinish
import Q7RawFit0732
import Q7SStampA07320
import Q7SepOr07320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect07320 : ∃ rs, Rectangle 7 3 2 false rs :=
  instance_done (d:=7) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R07320.forest)
    (l:=EdenSeven.R07320.inkL) (r:=EdenSeven.R07320.inkR)
    (by decide +kernel) Raw.fitted0732 i07320L i07320R EdenSeven.R07320.complete
theorem done0732 : Account 7 3 2 :=
  separate Raw.fitted0732 (by unfold shared; omega) rect07320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0732
