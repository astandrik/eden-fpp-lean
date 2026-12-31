import Q7SepFinish
import Q7RawFit1110
import Q7SStampA11100
import Q7SepOr11100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11100 : ∃ rs, Rectangle 11 1 0 false rs :=
  instance_done (d:=11) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R11100.forest)
    (l:=EdenSeven.R11100.inkL) (r:=EdenSeven.R11100.inkR)
    (by decide +kernel) Raw.fitted1110 i11100L i11100R EdenSeven.R11100.complete
theorem done1110 : Account 11 1 0 :=
  separate Raw.fitted1110 (by unfold shared; omega) rect11100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1110
