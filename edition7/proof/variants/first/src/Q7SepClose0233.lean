import Q7SepFinish
import Q7RawFit0233
import Q7SStampA02330
import Q7SepOr02330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02330 : ∃ rs, Rectangle 2 3 3 false rs :=
  instance_done (d:=2) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R02330.forest)
    (l:=EdenSeven.R02330.inkL) (r:=EdenSeven.R02330.inkR)
    (by decide +kernel) Raw.fitted0233 i02330L i02330R EdenSeven.R02330.complete
theorem done0233 : Account 2 3 3 :=
  separate Raw.fitted0233 (by unfold shared; omega) rect02330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0233
