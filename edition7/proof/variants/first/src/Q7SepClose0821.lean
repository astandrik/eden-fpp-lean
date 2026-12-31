import Q7SepFinish
import Q7RawFit0821
import Q7SStampA08210
import Q7SepOr08210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08210 : ∃ rs, Rectangle 8 2 1 false rs :=
  instance_done (d:=8) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R08210.forest)
    (l:=EdenSeven.R08210.inkL) (r:=EdenSeven.R08210.inkR)
    (by decide +kernel) Raw.fitted0821 i08210L i08210R EdenSeven.R08210.complete
theorem done0821 : Account 8 2 1 :=
  separate Raw.fitted0821 (by unfold shared; omega) rect08210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0821
