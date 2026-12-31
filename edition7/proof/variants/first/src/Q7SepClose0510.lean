import Q7SepFinish
import Q7RawFit0510
import Q7SStampA05100
import Q7SepOr05100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05100 : ∃ rs, Rectangle 5 1 0 false rs :=
  instance_done (d:=5) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R05100.forest)
    (l:=EdenSeven.R05100.inkL) (r:=EdenSeven.R05100.inkR)
    (by decide +kernel) Raw.fitted0510 i05100L i05100R EdenSeven.R05100.complete
theorem done0510 : Account 5 1 0 :=
  separate Raw.fitted0510 (by unfold shared; omega) rect05100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0510
