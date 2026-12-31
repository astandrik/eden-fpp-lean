import Q7SepFinish
import Q7RawFit0833
import Q7SStampA08330
import Q7SepOr08330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08330 : ∃ rs, Rectangle 8 3 3 false rs :=
  instance_done (d:=8) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R08330.forest)
    (l:=EdenSeven.R08330.inkL) (r:=EdenSeven.R08330.inkR)
    (by decide +kernel) Raw.fitted0833 i08330L i08330R EdenSeven.R08330.complete
theorem done0833 : Account 8 3 3 :=
  separate Raw.fitted0833 (by unfold shared; omega) rect08330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0833
