import Q7SepFinish
import Q7RawFit0113
import Q7SStampA01130
import Q7SepOr01130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect01130 : ∃ rs, Rectangle 1 1 3 false rs :=
  instance_done (d:=1) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R01130.forest)
    (l:=EdenSeven.R01130.inkL) (r:=EdenSeven.R01130.inkR)
    (by decide +kernel) Raw.fitted0113 i01130L i01130R EdenSeven.R01130.complete
theorem done0113 : Account 1 1 3 :=
  separate Raw.fitted0113 (by unfold shared; omega) rect01130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0113
