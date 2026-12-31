import Q7SepFinish
import Q7RawFit0831
import Q7SStampA08310
import Q7SepOr08310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08310 : ∃ rs, Rectangle 8 3 1 false rs :=
  instance_done (d:=8) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R08310.forest)
    (l:=EdenSeven.R08310.inkL) (r:=EdenSeven.R08310.inkR)
    (by decide +kernel) Raw.fitted0831 i08310L i08310R EdenSeven.R08310.complete
theorem done0831 : Account 8 3 1 :=
  separate Raw.fitted0831 (by unfold shared; omega) rect08310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0831
