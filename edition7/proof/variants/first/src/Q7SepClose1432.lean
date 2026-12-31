import Q7SepFinish
import Q7RawFit1432
import Q7SStampA14320
import Q7SepOr14320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14320 : ∃ rs, Rectangle 14 3 2 false rs :=
  instance_done (d:=14) (m:=3) (n:=2) (g:=false) (u:=EdenSeven.R14320.forest)
    (l:=EdenSeven.R14320.inkL) (r:=EdenSeven.R14320.inkR)
    (by decide +kernel) Raw.fitted1432 i14320L i14320R EdenSeven.R14320.complete
theorem done1432 : Account 14 3 2 :=
  separate Raw.fitted1432 (by unfold shared; omega) rect14320

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1432
