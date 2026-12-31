import Q7SepFinish
import Q7RawFit1112
import Q7SStampA11120
import Q7SepOr11120

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11120 : ∃ rs, Rectangle 11 1 2 false rs :=
  instance_done (d:=11) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R11120.forest)
    (l:=EdenSeven.R11120.inkL) (r:=EdenSeven.R11120.inkR)
    (by decide +kernel) Raw.fitted1112 i11120L i11120R EdenSeven.R11120.complete
theorem done1112 : Account 11 1 2 :=
  separate Raw.fitted1112 (by unfold shared; omega) rect11120

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1112
