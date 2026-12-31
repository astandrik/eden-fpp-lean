import Q7SepFinish
import Q7RawFit1030
import Q7SStampA10300
import Q7SepOr10300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10300 : ∃ rs, Rectangle 10 3 0 false rs :=
  instance_done (d:=10) (m:=3) (n:=0) (g:=false) (u:=EdenSeven.R10300.forest)
    (l:=EdenSeven.R10300.inkL) (r:=EdenSeven.R10300.inkR)
    (by decide +kernel) Raw.fitted1030 i10300L i10300R EdenSeven.R10300.complete
theorem done1030 : Account 10 3 0 :=
  separate Raw.fitted1030 (by unfold shared; omega) rect10300

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1030
