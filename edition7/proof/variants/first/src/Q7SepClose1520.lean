import Q7SepFinish
import Q7RawFit1520
import Q7SStampA15200
import Q7SepOr15200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15200 : ∃ rs, Rectangle 15 2 0 false rs :=
  instance_done (d:=15) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R15200.forest)
    (l:=EdenSeven.R15200.inkL) (r:=EdenSeven.R15200.inkR)
    (by decide +kernel) Raw.fitted1520 i15200L i15200R EdenSeven.R15200.complete
theorem done1520 : Account 15 2 0 :=
  separate Raw.fitted1520 (by unfold shared; omega) rect15200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1520
