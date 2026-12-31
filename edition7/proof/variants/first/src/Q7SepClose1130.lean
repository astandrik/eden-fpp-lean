import Q7SepFinish
import Q7RawFit1130
import Q7SStampA11300
import Q7SepOr11300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11300 : ∃ rs, Rectangle 11 3 0 false rs :=
  instance_done (d:=11) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R11300.forest)
    (l:=EdenSeven.R11300.inkL) (r:=EdenSeven.R11300.inkR)
    (by decide +kernel) Raw.fitted1130 i11300L i11300R EdenSeven.R11300.complete
theorem done1130 : Account 11 3 0 :=
  separate Raw.fitted1130 (by unfold shared; omega) rect11300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1130
