import Q7SepFinish
import Q7RawFit0913
import Q7SStampA09130
import Q7SepOr09130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect09130 : ∃ rs, Rectangle 9 1 3 false rs :=
  instance_done (d:=9) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R09130.forest)
    (l:=EdenSeven.R09130.inkL) (r:=EdenSeven.R09130.inkR)
    (by decide +kernel) Raw.fitted0913 i09130L i09130R EdenSeven.R09130.complete
theorem done0913 : Account 9 1 3 :=
  separate Raw.fitted0913 (by unfold shared; omega) rect09130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0913
