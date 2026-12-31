import Q7SepFinish
import Q7RawFit1510
import Q7SStampA15100
import Q7SepOr15100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15100 : ∃ rs, Rectangle 15 1 0 false rs :=
  instance_done (d:=15) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R15100.forest)
    (l:=EdenSeven.R15100.inkL) (r:=EdenSeven.R15100.inkR)
    (by decide +kernel) Raw.fitted1510 i15100L i15100R EdenSeven.R15100.complete
theorem done1510 : Account 15 1 0 :=
  separate Raw.fitted1510 (by unfold shared; omega) rect15100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1510
