import Q7SepFinish
import Q7RawFit0803
import Q7SStampA08030
import Q7SepOr08030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08030 : ∃ rs, Rectangle 8 0 3 false rs :=
  instance_done (d:=8) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R08030.forest)
    (l:=EdenSeven.R08030.inkL) (r:=EdenSeven.R08030.inkR)
    (by decide +kernel) Raw.fitted0803 i08030L i08030R EdenSeven.R08030.complete
theorem done0803 : Account 8 0 3 :=
  separate Raw.fitted0803 (by unfold shared; omega) rect08030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0803
