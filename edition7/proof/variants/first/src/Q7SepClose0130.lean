import Q7SepFinish
import Q7RawFit0130
import Q7SStampA01300
import Q7SepOr01300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01300 : ∃ rs, Rectangle 1 3 0 false rs :=
  instance_done (d:=1) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R01300.forest)
    (l:=EdenSeven.R01300.inkL) (r:=EdenSeven.R01300.inkR)
    (by decide +kernel) Raw.fitted0130 i01300L i01300R EdenSeven.R01300.complete
theorem done0130 : Account 1 3 0 :=
  separate Raw.fitted0130 (by unfold shared; omega) rect01300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0130
