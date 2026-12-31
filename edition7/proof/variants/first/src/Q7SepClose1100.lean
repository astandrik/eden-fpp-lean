import Q7SepFinish
import Q7RawFit1100
import Q7SStampA11000
import Q7SepOr11000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect11000 : ∃ rs, Rectangle 11 0 0 false rs :=
  instance_done (d:=11) (m:=0) (n:=0) (g:=false) (u:=EdenSeven.R11000.forest)
    (l:=EdenSeven.R11000.inkL) (r:=EdenSeven.R11000.inkR)
    (by decide +kernel) Raw.fitted1100 i11000L i11000R EdenSeven.R11000.complete
theorem done1100 : Account 11 0 0 :=
  separate Raw.fitted1100 (by unfold shared; omega) rect11000

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1100
