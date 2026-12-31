import Q7SepFinish
import Q7RawFit1411
import Q7SStampA14110
import Q7SepOr14110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14110 : ∃ rs, Rectangle 14 1 1 false rs :=
  instance_done (d:=14) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R14110.forest)
    (l:=EdenSeven.R14110.inkL) (r:=EdenSeven.R14110.inkR)
    (by decide +kernel) Raw.fitted1411 i14110L i14110R EdenSeven.R14110.complete
theorem done1411 : Account 14 1 1 :=
  separate Raw.fitted1411 (by unfold shared; omega) rect14110

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1411
