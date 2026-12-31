import Q7SepFinish
import Q7RawFit1020
import Q7SStampA10200
import Q7SepOr10200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect10200 : ∃ rs, Rectangle 10 2 0 false rs :=
  instance_done (d:=10) (m:=2) (n:=0) (g:=false) (u:=EdenSeven.R10200.forest)
    (l:=EdenSeven.R10200.inkL) (r:=EdenSeven.R10200.inkR)
    (by decide +kernel) Raw.fitted1020 i10200L i10200R EdenSeven.R10200.complete
theorem done1020 : Account 10 2 0 :=
  separate Raw.fitted1020 (by unfold shared; omega) rect10200

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1020
