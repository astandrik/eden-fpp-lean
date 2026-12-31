import Q7SepFinish
import Q7RawFit1410
import Q7SStampA14100
import Q7SepOr14100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14100 : ∃ rs, Rectangle 14 1 0 false rs :=
  instance_done (d:=14) (m:=1) (n:=0) (g:=false) (u:=EdenSeven.R14100.forest)
    (l:=EdenSeven.R14100.inkL) (r:=EdenSeven.R14100.inkR)
    (by decide +kernel) Raw.fitted1410 i14100L i14100R EdenSeven.R14100.complete
theorem done1410 : Account 14 1 0 :=
  separate Raw.fitted1410 (by unfold shared; omega) rect14100

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1410
