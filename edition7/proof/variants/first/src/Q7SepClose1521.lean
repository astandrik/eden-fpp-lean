import Q7SepFinish
import Q7RawFit1521
import Q7SStampA15210
import Q7SepOr15210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15210 : ∃ rs, Rectangle 15 2 1 false rs :=
  instance_done (d:=15) (m:=2) (n:=1) (g:=false) (u:=EdenSeven.R15210.forest)
    (l:=EdenSeven.R15210.inkL) (r:=EdenSeven.R15210.inkR)
    (by decide +kernel) Raw.fitted1521 i15210L i15210R EdenSeven.R15210.complete
theorem done1521 : Account 15 2 1 :=
  separate Raw.fitted1521 (by unfold shared; omega) rect15210

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1521
