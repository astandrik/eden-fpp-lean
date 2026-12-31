import Q7SepFinish
import Q7RawFit0933
import Q7SStampA09330
import Q7SepOr09330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09330 : ∃ rs, Rectangle 9 3 3 false rs :=
  instance_done (d:=9) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R09330.forest)
    (l:=EdenSeven.R09330.inkL) (r:=EdenSeven.R09330.inkR)
    (by decide +kernel) Raw.fitted0933 i09330L i09330R EdenSeven.R09330.complete
theorem done0933 : Account 9 3 3 :=
  separate Raw.fitted0933 (by unfold shared; omega) rect09330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0933
