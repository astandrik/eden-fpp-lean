import Q7SepFinish
import Q7RawFit0813
import Q7SStampA08130
import Q7SepOr08130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08130 : ∃ rs, Rectangle 8 1 3 false rs :=
  instance_done (d:=8) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R08130.forest)
    (l:=EdenSeven.R08130.inkL) (r:=EdenSeven.R08130.inkR)
    (by decide +kernel) Raw.fitted0813 i08130L i08130R EdenSeven.R08130.complete
theorem done0813 : Account 8 1 3 :=
  separate Raw.fitted0813 (by unfold shared; omega) rect08130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0813
