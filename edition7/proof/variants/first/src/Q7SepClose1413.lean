import Q7SepFinish
import Q7RawFit1413
import Q7SStampA14130
import Q7SepOr14130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14130 : ∃ rs, Rectangle 14 1 3 false rs :=
  instance_done (d:=14) (m:=1) (n:=3) (g:=false) (u:=EdenSeven.R14130.forest)
    (l:=EdenSeven.R14130.inkL) (r:=EdenSeven.R14130.inkR)
    (by decide +kernel) Raw.fitted1413 i14130L i14130R EdenSeven.R14130.complete
theorem done1413 : Account 14 1 3 :=
  separate Raw.fitted1413 (by unfold shared; omega) rect14130

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1413
