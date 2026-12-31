import Q7SepFinish
import Q7RawFit1530
import Q7SStampA15300
import Q7SepOr15300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15300 : ∃ rs, Rectangle 15 3 0 false rs :=
  instance_done (d:=15) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R15300.forest)
    (l:=EdenSeven.R15300.inkL) (r:=EdenSeven.R15300.inkR)
    (by decide +kernel) Raw.fitted1530 i15300L i15300R EdenSeven.R15300.complete
theorem done1530 : Account 15 3 0 :=
  separate Raw.fitted1530 (by unfold shared; omega) rect15300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1530
