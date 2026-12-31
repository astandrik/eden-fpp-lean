import Q7SepFinish
import Q7RawFit1111
import Q7SStampA11110
import Q7SepOr11110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11110 : ∃ rs, Rectangle 11 1 1 false rs :=
  instance_done (d:=11) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R11110.forest)
    (l:=EdenSeven.R11110.inkL) (r:=EdenSeven.R11110.inkR)
    (by decide +kernel) Raw.fitted1111 i11110L i11110R EdenSeven.R11110.complete
theorem done1111 : Account 11 1 1 :=
  separate Raw.fitted1111 (by unfold shared; omega) rect11110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1111
