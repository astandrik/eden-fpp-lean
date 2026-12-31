import Q7SepFinish
import Q7RawFit0023
import Q7SStampA00230
import Q7SepOr00230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00230 : ∃ rs, Rectangle 0 2 3 false rs :=
  instance_done (d:=0) (m:=2) (n:=3) (g:=false) (u:=EdenSeven.R00230.forest)
    (l:=EdenSeven.R00230.inkL) (r:=EdenSeven.R00230.inkR)
    (by decide +kernel) Raw.fitted0023 i00230L i00230R EdenSeven.R00230.complete
theorem done0023 : Account 0 2 3 :=
  separate Raw.fitted0023 (by unfold shared; omega) rect00230

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0023
