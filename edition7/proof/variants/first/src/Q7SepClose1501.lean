import Q7SepFinish
import Q7RawFit1501
import Q7SStampA15010
import Q7SepOr15010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect15010 : ∃ rs, Rectangle 15 0 1 false rs :=
  instance_done (d:=15) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R15010.forest)
    (l:=EdenSeven.R15010.inkL) (r:=EdenSeven.R15010.inkR)
    (by decide +kernel) Raw.fitted1501 i15010L i15010R EdenSeven.R15010.complete
theorem done1501 : Account 15 0 1 :=
  separate Raw.fitted1501 (by unfold shared; omega) rect15010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1501
