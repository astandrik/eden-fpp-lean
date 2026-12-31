import Q7SepFinish
import Q7RawFit1122
import Q7SStampA11220
import Q7SepOr11220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11220 : ∃ rs, Rectangle 11 2 2 false rs :=
  instance_done (d:=11) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R11220.forest)
    (l:=EdenSeven.R11220.inkL) (r:=EdenSeven.R11220.inkR)
    (by decide +kernel) Raw.fitted1122 i11220L i11220R EdenSeven.R11220.complete
theorem done1122 : Account 11 2 2 :=
  separate Raw.fitted1122 (by unfold shared; omega) rect11220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1122
