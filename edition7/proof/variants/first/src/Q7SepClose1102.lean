import Q7SepFinish
import Q7RawFit1102
import Q7SStampA11020
import Q7SepOr11020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11020 : ∃ rs, Rectangle 11 0 2 false rs :=
  instance_done (d:=11) (m:=0) (n:=2) (g:=false) (u:=EdenSeven.R11020.forest)
    (l:=EdenSeven.R11020.inkL) (r:=EdenSeven.R11020.inkR)
    (by decide +kernel) Raw.fitted1102 i11020L i11020R EdenSeven.R11020.complete
theorem done1102 : Account 11 0 2 :=
  separate Raw.fitted1102 (by unfold shared; omega) rect11020

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1102
