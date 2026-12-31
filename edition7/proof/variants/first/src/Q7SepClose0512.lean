import Q7SepFinish
import Q7RawFit0512
import Q7SStampA05120
import Q7SepOr05120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05120 : ∃ rs, Rectangle 5 1 2 false rs :=
  instance_done (d:=5) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R05120.forest)
    (l:=EdenSeven.R05120.inkL) (r:=EdenSeven.R05120.inkR)
    (by decide +kernel) Raw.fitted0512 i05120L i05120R EdenSeven.R05120.complete
theorem done0512 : Account 5 1 2 :=
  separate Raw.fitted0512 (by unfold shared; omega) rect05120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0512
