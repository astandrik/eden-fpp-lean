import Q7SepFinish
import Q7RawFit1403
import Q7SStampA14030
import Q7SepOr14030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14030 : ∃ rs, Rectangle 14 0 3 false rs :=
  instance_done (d:=14) (m:=0) (n:=3) (g:=false) (u:=EdenSeven.R14030.forest)
    (l:=EdenSeven.R14030.inkL) (r:=EdenSeven.R14030.inkR)
    (by decide +kernel) Raw.fitted1403 i14030L i14030R EdenSeven.R14030.complete
theorem done1403 : Account 14 0 3 :=
  separate Raw.fitted1403 (by unfold shared; omega) rect14030

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1403
