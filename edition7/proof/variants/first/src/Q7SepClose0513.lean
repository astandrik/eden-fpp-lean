import Q7SepFinish
import Q7RawFit0513
import Q7SStampA05130
import Q7SepOr05130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05130 : ∃ rs, Rectangle 5 1 3 false rs :=
  instance_done (d:=5) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R05130.forest)
    (l:=EdenSeven.R05130.inkL) (r:=EdenSeven.R05130.inkR)
    (by decide +kernel) Raw.fitted0513 i05130L i05130R EdenSeven.R05130.complete
theorem done0513 : Account 5 1 3 :=
  separate Raw.fitted0513 (by unfold shared; omega) rect05130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0513
