import Q7SepFinish
import Q7RawFit0013
import Q7SStampA00130
import Q7SepOr00130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00130 : ∃ rs, Rectangle 0 1 3 false rs :=
  instance_done (d:=0) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R00130.forest)
    (l:=EdenSeven.R00130.inkL) (r:=EdenSeven.R00130.inkR)
    (by decide +kernel) Raw.fitted0013 i00130L i00130R EdenSeven.R00130.complete
theorem done0013 : Account 0 1 3 :=
  separate Raw.fitted0013 (by unfold shared; omega) rect00130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0013
