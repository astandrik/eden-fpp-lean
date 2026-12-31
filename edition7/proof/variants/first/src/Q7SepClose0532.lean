import Q7SepFinish
import Q7RawFit0532
import Q7SStampA05320
import Q7SepOr05320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05320 : ∃ rs, Rectangle 5 3 2 false rs :=
  instance_done (d:=5) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R05320.forest)
    (l:=EdenSeven.R05320.inkL) (r:=EdenSeven.R05320.inkR)
    (by decide +kernel) Raw.fitted0532 i05320L i05320R EdenSeven.R05320.complete
theorem done0532 : Account 5 3 2 :=
  separate Raw.fitted0532 (by unfold shared; omega) rect05320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0532
