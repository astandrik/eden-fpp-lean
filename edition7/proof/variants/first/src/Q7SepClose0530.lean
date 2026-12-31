import Q7SepFinish
import Q7RawFit0530
import Q7SStampA05300
import Q7SepOr05300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05300 : ∃ rs, Rectangle 5 3 0 false rs :=
  instance_done (d:=5) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R05300.forest)
    (l:=EdenSeven.R05300.inkL) (r:=EdenSeven.R05300.inkR)
    (by decide +kernel) Raw.fitted0530 i05300L i05300R EdenSeven.R05300.complete
theorem done0530 : Account 5 3 0 :=
  separate Raw.fitted0530 (by unfold shared; omega) rect05300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0530
