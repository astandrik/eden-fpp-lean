import Q7SepFinish
import Q7RawFit0823
import Q7SStampA08230
import Q7SepOr08230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08230 : ∃ rs, Rectangle 8 2 3 false rs :=
  instance_done (d:=8) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R08230.forest)
    (l:=EdenSeven.R08230.inkL) (r:=EdenSeven.R08230.inkR)
    (by decide +kernel) Raw.fitted0823 i08230L i08230R EdenSeven.R08230.complete
theorem done0823 : Account 8 2 3 :=
  separate Raw.fitted0823 (by unfold shared; omega) rect08230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0823
