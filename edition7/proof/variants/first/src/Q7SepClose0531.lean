import Q7SepFinish
import Q7RawFit0531
import Q7SStampA05310
import Q7SepOr05310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05310 : ∃ rs, Rectangle 5 3 1 false rs :=
  instance_done (d:=5) (m:=3) (n:=1) (g:=false) (u:=EdenSeven.R05310.forest)
    (l:=EdenSeven.R05310.inkL) (r:=EdenSeven.R05310.inkR)
    (by decide +kernel) Raw.fitted0531 i05310L i05310R EdenSeven.R05310.complete
theorem done0531 : Account 5 3 1 :=
  separate Raw.fitted0531 (by unfold shared; omega) rect05310

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0531
