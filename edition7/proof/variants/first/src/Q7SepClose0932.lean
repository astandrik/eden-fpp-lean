import Q7SepFinish
import Q7RawFit0932
import Q7SStampA09320
import Q7SepOr09320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09320 : ∃ rs, Rectangle 9 3 2 false rs :=
  instance_done (d:=9) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R09320.forest)
    (l:=EdenSeven.R09320.inkL) (r:=EdenSeven.R09320.inkR)
    (by decide +kernel) Raw.fitted0932 i09320L i09320R EdenSeven.R09320.complete
theorem done0932 : Account 9 3 2 :=
  separate Raw.fitted0932 (by unfold shared; omega) rect09320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0932
