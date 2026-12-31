import Q7SepFinish
import Q7RawFit0503
import Q7SStampA05030
import Q7SepOr05030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05030 : ∃ rs, Rectangle 5 0 3 false rs :=
  instance_done (d:=5) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R05030.forest)
    (l:=EdenSeven.R05030.inkL) (r:=EdenSeven.R05030.inkR)
    (by decide +kernel) Raw.fitted0503 i05030L i05030R EdenSeven.R05030.complete
theorem done0503 : Account 5 0 3 :=
  separate Raw.fitted0503 (by unfold shared; omega) rect05030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0503
