import Q7SepFinish
import Q7RawFit1512
import Q7SStampA15120
import Q7SepOr15120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15120 : ∃ rs, Rectangle 15 1 2 false rs :=
  instance_done (d:=15) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R15120.forest)
    (l:=EdenSeven.R15120.inkL) (r:=EdenSeven.R15120.inkR)
    (by decide +kernel) Raw.fitted1512 i15120L i15120R EdenSeven.R15120.complete
theorem done1512 : Account 15 1 2 :=
  separate Raw.fitted1512 (by unfold shared; omega) rect15120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1512
