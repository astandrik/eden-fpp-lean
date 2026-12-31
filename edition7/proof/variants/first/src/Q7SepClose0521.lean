import Q7SepFinish
import Q7RawFit0521
import Q7SStampA05210
import Q7SepOr05210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05210 : ∃ rs, Rectangle 5 2 1 false rs :=
  instance_done (d:=5) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R05210.forest)
    (l:=EdenSeven.R05210.inkL) (r:=EdenSeven.R05210.inkR)
    (by decide +kernel) Raw.fitted0521 i05210L i05210R EdenSeven.R05210.complete
theorem done0521 : Account 5 2 1 :=
  separate Raw.fitted0521 (by unfold shared; omega) rect05210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0521
