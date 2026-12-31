import Q7SepFinish
import Q7RawFit0230
import Q7SStampA02300
import Q7SepOr02300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect02300 : ∃ rs, Rectangle 2 3 0 false rs :=
  instance_done (d:=2) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R02300.forest)
    (l:=EdenSeven.R02300.inkL) (r:=EdenSeven.R02300.inkR)
    (by decide +kernel) Raw.fitted0230 i02300L i02300R EdenSeven.R02300.complete
theorem done0230 : Account 2 3 0 :=
  separate Raw.fitted0230 (by unfold shared; omega) rect02300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0230
