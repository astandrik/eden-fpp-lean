import Q7SepFinish
import Q7RawFit0922
import Q7SStampA09220
import Q7SepOr09220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09220 : ∃ rs, Rectangle 9 2 2 false rs :=
  instance_done (d:=9) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R09220.forest)
    (l:=EdenSeven.R09220.inkL) (r:=EdenSeven.R09220.inkR)
    (by decide +kernel) Raw.fitted0922 i09220L i09220R EdenSeven.R09220.complete
theorem done0922 : Account 9 2 2 :=
  separate Raw.fitted0922 (by unfold shared; omega) rect09220

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0922
