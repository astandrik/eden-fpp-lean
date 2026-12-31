import Q7SepFinish
import Q7RawFit0811
import Q7SStampA08110
import Q7SepOr08110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08110 : ∃ rs, Rectangle 8 1 1 false rs :=
  instance_done (d:=8) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R08110.forest)
    (l:=EdenSeven.R08110.inkL) (r:=EdenSeven.R08110.inkR)
    (by decide +kernel) Raw.fitted0811 i08110L i08110R EdenSeven.R08110.complete
theorem done0811 : Account 8 1 1 :=
  separate Raw.fitted0811 (by unfold shared; omega) rect08110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0811
