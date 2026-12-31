import Q7SepFinish
import Q7RawFit1500
import Q7SStampA15000
import Q7SepOr15000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15000 : ∃ rs, Rectangle 15 0 0 false rs :=
  instance_done (d:=15) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R15000.forest)
    (l:=EdenSeven.R15000.inkL) (r:=EdenSeven.R15000.inkR)
    (by decide +kernel) Raw.fitted1500 i15000L i15000R EdenSeven.R15000.complete
theorem done1500 : Account 15 0 0 :=
  separate Raw.fitted1500 (by unfold shared; omega) rect15000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1500
