import Q7SepFinish
import Q7RawFit0033
import Q7SStampA00330
import Q7SepOr00330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00330 : ∃ rs, Rectangle 0 3 3 false rs :=
  instance_done (d:=0) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R00330.forest)
    (l:=EdenSeven.R00330.inkL) (r:=EdenSeven.R00330.inkR)
    (by decide +kernel) Raw.fitted0033 i00330L i00330R EdenSeven.R00330.complete
theorem done0033 : Account 0 3 3 :=
  separate Raw.fitted0033 (by unfold shared; omega) rect00330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0033
