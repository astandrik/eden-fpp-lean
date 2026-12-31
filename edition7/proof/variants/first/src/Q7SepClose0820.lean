import Q7SepFinish
import Q7RawFit0820
import Q7SStampA08200
import Q7SepOr08200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08200 : ∃ rs, Rectangle 8 2 0 false rs :=
  instance_done (d:=8) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R08200.forest)
    (l:=EdenSeven.R08200.inkL) (r:=EdenSeven.R08200.inkR)
    (by decide +kernel) Raw.fitted0820 i08200L i08200R EdenSeven.R08200.complete
theorem done0820 : Account 8 2 0 :=
  separate Raw.fitted0820 (by unfold shared; omega) rect08200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0820
